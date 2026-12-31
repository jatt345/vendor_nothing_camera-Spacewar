# Copyright (C) 2022 Paranoid Android
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# Properties
# Note: vendor.camera.aux.packagelist is defined in
# device/nothing/Spacewar/properties/system.prop and
# persist.vendor.camera.privapp.list in
# device/nothing/Spacewar/properties/vendor.prop so the full
# stock + Snapchat (com.snapchat.android) + OIS/CIT list is preserved.
PRODUCT_SYSTEM_EXT_PROPERTIES += \
    ro.com.google.lens.oem_camera_package=com.nothing.camera

# Camera
$(call inherit-product, vendor/nothing/camera/camera-vendor.mk)
