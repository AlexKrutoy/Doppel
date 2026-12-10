-- Copyright 2017-2019 Marcel Bokhorst (M66B)
-- Copyright 2026 akano12

-- The fields of android.os.Build, faked with the profile of a device like any other, which the values screen keeps
-- (the settings value.*, for one app or for all apps): an app which reads Build.MODEL, Build.BRAND, the SoC and the
-- build of the device does not see the build machine the app is hooked on, which no phone of a maker is, and not the
-- same 'unknown' for every field, which no phone answers either. Each field takes the value of its setting, so a
-- profile is changed in the app, for one app or for all of them, without stopping it. A field without a setting stays
-- 'unknown', Android's value of a property which is not set.

-- Android sets the fields from the properties of the build (Build.java), which the vendor, the ROM and the build
-- machine of a device set: the model and the market name of a Pixel, like shiba and Pixel 8 Pro, the brand of the
-- maker of a Samsung, like samsung, the board and the hardware of the chip, like tensor and shiba, the bootloader and
-- the radio, the SoC and its vendor, the id and the incremental of the build, and its type and tags, like user and
-- release-keys. FINGERPRINT is not here: Android makes it of the other fields (see fingerprint of
-- systemproperties_get), so a setting of it alone would disagree with them.
function profile(param)
    return {
        ['#BOARD'] = param:getSetting('value.board'),
        ['#BOOTLOADER'] = param:getSetting('value.bootloader'),
        ['#BRAND'] = param:getSetting('value.brand'),
        ['#DEVICE'] = param:getSetting('value.device'),
        ['#DISPLAY'] = param:getSetting('value.build_id'),
        ['#HARDWARE'] = param:getSetting('value.hardware'),
        ['#HOST'] = param:getSetting('value.build_host'),
        ['#ID'] = param:getSetting('value.build_id'),
        ['#MANUFACTURER'] = param:getSetting('value.manufacturer'),
        ['#MODEL'] = param:getSetting('value.model'),
        ['#PRODUCT'] = param:getSetting('value.product'),
        ['#RADIO'] = param:getSetting('value.radio'),
        ['#TAGS'] = param:getSetting('value.build_tags'),
        ['#TYPE'] = param:getSetting('value.build_type'),
        ['#USER'] = param:getSetting('value.build_user'),
        ['#SOC_MODEL'] = param:getSetting('value.soc_model'),
        ['#SOC_MANUFACTURER'] = param:getSetting('value.soc_manufacturer'),
        ['#SKU'] = param:getSetting('value.sku'),
        ['#ODM_SKU'] = param:getSetting('value.odm_sku'),
        ['#STRONGBOX_MANUFACTURER'] = param:getSetting('value.strongbox_manufacturer'),
        ['#STRONGBOX_MODEL'] = param:getSetting('value.strongbox_model'),
        ['#INCREMENTAL'] = param:getSetting('value.build_incremental'),
        -- The radio of the device, which Build.RADIO holds too: the method gives the version of it
        ['getRadioVersion'] = param:getSetting('value.radio')
    }
end

function after(hook, param)
    local result = param:getResult()
    -- No value stays, like Build.getRadioVersion of a device without a radio, and the fields of Android's build set
    if result == nil or result == '' then
        return false
    end

    local fake = profile(param)[hook:getMethodName()]
    if fake == nil or fake == '' then
        fake = 'unknown'
    end
    if result == fake then
        return false
    end

    param:setResult(fake)
    return true, result, fake
end
