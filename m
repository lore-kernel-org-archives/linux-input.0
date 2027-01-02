Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.32.119.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798922135;
	b=lWe2L/VCcrjzQgxJKjdEmtF2CRipSWNAAm3rjo+rrMuFcNH/QzlelJ+LFXhIlWFl9E6m
	 JoQfqhWpCAkgEVjrWyvW7VYf3MTa0CrGFVo0aAdACzUGC7XJrgb7Q4F8duHcJaaIy3BVi
	 fZKdBLTa08kT6I5fT5OEpaC831JEmj6auYqbuwpOIeknZsr6LhxT9Cyshg9dgpcDKCT8N
	 VBKHAyS7S89xxgMIDxrzOaDSHkW/awF4KdaIOahOAPubUxBDh/J9iFF74Dw2zviQ6St8k
	 xkE8hoOPH0V0zrp72njQDN4yNE7n3bwUbuSTyQoTNtJYAQs597o1sMHby4avehPm9eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798922135;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=csrOi89t1ZGe7scn3CmZ9pWq4mRW/Wl6HpOjvLULwiQ=;
	b=0C8WtIbLkDr8su9xn4kYx1zKOJJ4lxBKtq6OgSWvxYX2JHFt2rTiPfjHxG1mAgoQWMMz
	 R6+8uRR0EK4MmeSmtP3Cr2daLdOKXRbTy58E8qcd5s/G7zoSu6xzJFus8HeQDIlKy5upm
	 T/HjNH0e7xrtdjzjvvy+BoLdxZU6ekNozNmdfFmuQAbZny9iHrwFaSm+sZccLiLIsZJ28
	 PNeZQvPpqIqpsZ29NcT3mlAWkgelOlYNMCLnD8NqU86UHvN3OSmmI/Gt4G8SexiLX9ZS6
	 FDTuR1szITXoYqtTux9O8VD5+m2a6ci0e4e86cSeW2JMYVG2H55YEztps5lX2CF6bPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=178.32.119.138
Received: from 6.mo583.mail-out.ovh.net (6.mo583.mail-out.ovh.net [178.32.119.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE59606A68D
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 20:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EE59606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director7.ghost.mail-out.ovh.net (unknown [10.110.54.112])
	by mo583.mail-out.ovh.net (Postfix) with ESMTP id 4k1srH42Y4z5vkJ
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 20:35:27 +0000 (UTC)
Received: from ghost-submission-5ff4cb4fd7-6qr2b (unknown [10.109.254.51])
	by director7.ghost.mail-out.ovh.net (Postfix) with ESMTPS id B6EF0C00FA;
	Sat,  2 Jan 2027 20:35:26 +0000 (UTC)
Received: from axos-project.com ([37.59.142.103])
	by ghost-submission-5ff4cb4fd7-6qr2b with ESMTPSA
	id k/erIY5fOWsgIwgAMpkrLg
	(envelope-from <ardox@axos-project.com>); Sat, 02 Jan 2027 20:35:26 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-103G00547265006-9ae4-45d1-ad25-6e141a1d2a7a,
                    522AEA16A9A85BEF1BECC592E57EFC721AC52E62) smtp.auth=ardox@axos-project.com
X-OVh-ClientIp:88.188.1.141
From: Adrian Arjoca <ardox@axos-project.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Adrian Arjoca <ardox@axos-project.com>
Subject: [PATCH v5 0/8] HID/IIO: Support Shinetech ASUS HPD sensor and harden hid-sensor-prox
Date: Sat,  2 Jan 2027 21:35:36 +0100
Message-ID: <20270102203544.8354-1-ardox@axos-project.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
x-ovh-tracer-id: 6885722357913086698
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTFrK09RvnVQYo93g3rut3CqZ5sal7a0QdBOChlrNb2J/JHZt4847I5DkU6GvL3g6zW9S4QsESBKnOouFCQL0zAxWInwQGNYSETe+5O4HAP8woAjHELH653cro2TmTU6Dbukqu8LsVo6JcjIY8Kh+oTTb5rUy3UUGmmgGphWCtmxp0frN7CK+BvhIarc+2orN3TG8NaLifD0DzNlEALw6sZuXlhYiO/jl+vg+VeLC9Othjc9DFjCCHCqjKs6398QWpoojGmhnu0UpN9nbB7z4/BUHLK2dGe/KfDULG0rCJKBKno107SHphv8AvBVe1mjT+U5gWd7sB/PDVPqfbzG07j6GiqaQ2cs7r59wYu2bpYqKFvEj/cCXQmhW0zrGNDGSriCDQB/e2qecHYAAIwz9ndDPp0iozuQkoiEsr/Bo7AFwjRLxjT9E4C8szMUF+QhvA56T8timJb/p4gs9AcTc/2S7WDTUtvN6RvIiFvskbKi9NLuiGWCs8VNmdHfTJepEjdqk9/PSX4lSleg+DYmTX5vPXMfnlufcNv0eqbL7eiZzbbFeicSp+0jP3nFy7TGViJdy6eLuO3ialj1uHEP7mf7qdgukxjAjl2LHNnU5FDKPvwBGq1WFWUPS6rbuRYg3Mf+hhBnqc1F3G5c90X1VOfqPuTBRbY9yLdXUPrcRrywYQ
DKIM-Signature: a=rsa-sha256; bh=csrOi89t1ZGe7scn3CmZ9pWq4mRW/Wl6HpOjvLULwiQ=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1798922127; v=1;
 b=TgxvRqk1JG3wPngXmSStHTN9ATTanKaldqM1YE+0o9IlK1QuE/4a4onRBSV9dmsB/UCRx2Jk
 mw1ABlUqQOYNO2864xGIQzlU1/gwgU7n95x9QNWsaROJZMl8j0TUAhQxXA6HL5r5OlmOzbdtpu+
 wxfQrBsx0aftFGoAUZ0iaibCAd6RZB9vp1cYWe3rjpY2HmDmT1m/0wysAS0eEHUumqBppqrQjVg
 64AVHCkeya/i3Ef3pKeGzKBjlXreARtMja2Im1OGLglxJ5ZjIDyCpjilalAEvRtDt+EzYN+nKnB
 a2/C73iBiUsV4kUV216A/KMNkt+uwvD8pIZi5CAakRtuw==

This series enables Human Presence Detection (HPD) on laptops equipped
with the Shinetech ASUS FHD webcam sensor hub (3277:0059), such as the
ASUS Zenbook S 16 (UM5606GA), and fixes several general issues in
hid-sensor-hub and hid-sensor-prox uncovered during bring-up:

1. Refactor sensor_hub_raw_event() into smaller helpers (no functional
   changes) as a precursor to the Ordinal 1 / NullState fix.
2. Fall back to Ordinal 1 fields when top-level fields report zero or
   out-of-range NullState sentinels, while preserving valid boolean
   zeros and hid-sensor-custom FIFO framing.
3. Patch the 0-based enum logical bounds in the Shinetech 3277:0059
   report descriptor to match its 1-based firmware values.
4. Fix pre-existing sample signedness, unaligned multi-byte reads,
   scan_type sign advertisements, and HUMAN_PROXIMITY sensitivity
   matching in hid-sensor-prox.
5. Widen struct iio_chan_spec info_mask_* bitmaps from unsigned long
   to u64 so enum iio_chan_info_enum can grow past 32 entries on
   32-bit architectures.
6. Add IIO_CHAN_INFO_NODATAVAL ("nodataval") to the core IIO channel
   info attributes and document its sysfs ABI.
7. Expose per-channel HID NullState sentinels in hid-sensor-prox via
   IIO_CHAN_INFO_NODATAVAL and normalize out-of-range proximity
   readings to that sentinel.
8. Expose human presence transitions as standard IIO threshold events
   with userspace enable and threshold value controls, preserving and
   restoring the configured threshold across runtime and system PM.

Changes in v5:
- Patch 1 (hid-sensor-hub refactor):
  - Check pending->index == pending->max_raw_size rather than >= and
    use unsigned int sz with min() in sensor_hub_append_pending_chunk().
  - Use the Elvis operator (?:) for field->physical ?:
    field->application and field->logical ?: field->usage->hid.
- Patch 2 (hid-sensor-hub Ordinal 1 / NullState):
  - Prefer non-ordinal fields in sensor_hub_input_get_attribute_info(),
    falling back to Ordinal 1 when no top-level field exists.
  - Defer pending top-level reads on the stack of sensor_hub_raw_event()
    rather than freeing/reallocating pending->raw_data mid-report.
  - Handle 32-bit unsigned logical bounds and omitted (0..0) bounds
    properly, cast s32/u32 reads to s64, use field->report_offset, and
    require matching scalar byte widths before substituting Ordinal 1.
  - Forward Ordinal 1 NullState sentinels (e.g. 0xFFFF distance when no
    target is detected) when a non-boolean top-level field sits at 0,
    while keeping valid 0 readings on boolean 0..1 fields.
  - Keep capture_sample() calls for non-substituting Ordinal fields so
    hid-sensor-custom FIFO framing stays synchronized.
- Patch 3 (Shinetech 3277:0059 fixup): move USB_VENDOR_ID_SHINETECH and
  USB_DEVICE_ID_SHINETECH_ASUS_FHD_CAM to drivers/hid/hid-ids.h.
- Patches 4-7 (split former v4 Patch 4 per Jonathan Cameron):
  - Split pre-existing signedness, unaligned access, scan_type, and
    HUMAN_PROXIMITY sensitivity fixes into Patch 4 (with unsigned * 100U
    attention scaling and IIO_VAL_INT_64 for 4-byte unsigned reads).
  - Replace custom ext_info nodataval attributes with a core
    IIO_CHAN_INFO_NODATAVAL info_mask element: widen struct
    iio_chan_spec info_mask_* bitmaps to u64 (Patch 5), add
    IIO_CHAN_INFO_NODATAVAL and its sysfs ABI documentation for
    KernelVersion 7.5 (Patch 6), and wire it up in hid-sensor-prox
    with omitted (0..0) / 32-bit unsigned bound handling (Patch 7).
- Patch 8 (hid-sensor-prox events & threshold):
  - Move HID_USAGE_SENSOR_DATA_MOD_MAXIMUM/MINIMUM/THRESHOLD_LOW to
    include/linux/hid-sensor-ids.h and read static min/max bounds once
    at probe with narrow signed sign-extension.
  - Stop power-cycling the sensor in prox_read/write_event_value(),
    eliminating D0/D4 ISP thrashing, the threshold_lock vs runtime PM
    deadlock, and CONFIG_PM=n power-off regressions.
  - Stage THRESHOLD_LOW prior to D0_FULL_POWER in runtime resume and
    sync afterwards, mark runtime PM last_busy so the 3-second
    autosuspend delay functions properly, serialize presence event state
    with an IRQ-safe spinlock, keep system resume asynchronous via
    system_dfl_wq, and suspend synchronously on driver removal.

Changes in v4:
- Split Patch 1 (hid-sensor-hub) into a pure no-functional-change
  refactor precursor (Patch 1) and the Ordinal 1 / NullState fix
  (Patch 2), applying style feedback (for-loop scoped index variables,
  removing redundant pending->status check, using up to 100 chars where
  wrapping hurt readability).
- Patch 3 (Shinetech 3277:0059 report fixup): unchanged.
- Patch 4 (hid-sensor-prox NullState): drop silent clamping to 0 /
  logical_maximum; normalize out-of-range NullState values to a
  deterministic per-channel sentinel and expose it via
  in_proximity*_nodataval.
- Patch 5 (hid-sensor-prox threshold): drop the hardcoded 1200 mm
  default threshold; expose human presence transitions as IIO threshold
  events (IIO_EV_TYPE_THRESH / IIO_EV_DIR_EITHER) with standard
  userspace enable and threshold value controls, while keeping PM
  suspend/resume restoration of the userspace-configured threshold.

Changes in v3:
- Patch 3: Clamp out-of-range NullState readings to
  attr->logical_maximum for HID_USAGE_SENSOR_HUMAN_PROXIMITY (keeping 0
  for HUMAN_PRESENCE and HUMAN_ATTENTION) in both prox_read_raw() and
  prox_capture_sample(), and update the commit message accordingly.
- Patch 4: Use pm_runtime_force_suspend() and pm_runtime_force_resume()
  for the system sleep PM callbacks to avoid redundant suspend/resume on
  already runtime-suspended devices (keeping the runtime PM callbacks
  separate since pm_runtime_force_*() are system-sleep helpers).

Changes in v2:
- Drop the pending buffer locking patch (already addressed by Lee
  Jones's "HID: sensor-hub: Serialise synchronous read teardown under
  data->lock").
- Add Fixes tag to the Ordinal 1 / NullState patch and restore block
  comment formatting in hid-sensor-hub.c.
- Clarify in the commit message that out-of-range NullState readings are
  reported as 0 in IIO read_raw and buffers.
- Use guard(mutex), devm_mutex_init(), dev_dbg(), min(), early returns
  in PM callbacks, and express sub-meter unit resolutions in mm in
  hid-sensor-prox.c.
- Use full legal name in From and Signed-off-by.

Adrian Arjoca (8):
  HID: hid-sensor-hub: Refactor sensor_hub_raw_event() for readability
  HID: hid-sensor-hub: Support Ordinal 1 fallback and filter NullState
    values
  HID: hid-sensor-hub: Fix 1-based enum bounds on Shinetech ASUS HPD
    sensor
  iio: light: hid-sensor-prox: Fix sample signedness, alignment, and
    sensitivity usage
  iio: core: Widen channel info_mask bitmaps to u64
  iio: core: Add IIO_CHAN_INFO_NODATAVAL channel info attribute
  iio: light: hid-sensor-prox: Expose NullState sentinels via
    IIO_CHAN_INFO_NODATAVAL
  iio: light: hid-sensor-prox: Expose presence as IIO event with
    threshold controls

 Documentation/ABI/testing/sysfs-bus-iio |  13 +
 drivers/hid/hid-ids.h                   |   3 +
 drivers/hid/hid-sensor-hub.c            | 477 +++++++++++++---
 drivers/iio/adc/ad7476.c                |   4 +-
 drivers/iio/adc/max11410.c              |   8 +-
 drivers/iio/dac/ltc2664.c               |   4 +-
 drivers/iio/dac/ltc2688.c               |   4 +-
 drivers/iio/industrialio-core.c         |  30 +-
 drivers/iio/light/hid-sensor-prox.c     | 709 +++++++++++++++++++++++-
 include/linux/hid-sensor-ids.h          |   3 +
 include/linux/iio/iio.h                 |  33 +-
 include/linux/iio/types.h               |   1 +
 12 files changed, 1152 insertions(+), 137 deletions(-)

-- 
2.98.0

