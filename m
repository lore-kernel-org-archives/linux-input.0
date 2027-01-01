Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=87.98.184.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813178;
	b=ctKNPeiOdWl2CJlKtK4VBtXPFxnvib5Q+35/jWBiWuOSOGK5E6sSEuRoZYkCQR0t+YBy
	 fGMV8nK20TxIBKNvpcxOADboiatNMqMfo7IMuaBy5BXZuzVtTuthcuDki6hbZvqQL9rHd
	 F/Yq27RTXwgfEBWY+skCe0r4xV8UxCKIm7QsV/nRik7Lmyqj/UwFdGr7bRRtxIBJGBInU
	 z/W/6kLjIuOt8b9NIH5PHIBhKr9gdstpzvCJraFKKNVY5OgImARBSK2VHtOk53J5/0Srs
	 03HDUPADqOepxEefDfgKrFb/MVlBS6Q7Qh35GyyvPksSGDCm/qZ9zmVKRGRsEHUFFUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813178;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=saqowy+DBqK2ZVLtAh3BY6SPSkTAxtrKiyezY5qdVtI=;
	b=mvwsm0XfPuccdI5AOZzF8qjMD8FBfvitWugNbHPjgoHMaQaWgR6rgEiaEKrbicy0x0sq
	 zer/X96C4hsF+I3raHOxBwsy5dZXPp614oe1FJzKzHLTp8xQxJd6wjEWrinW+Z+MMPzIL
	 PYUzWd2o/gVlloL+9WM1oVsWRjWaYReE5T+9Jw2+yq+Rgnel5lKcbGmOpkVuSsn0mIZqB
	 DjEtzCc48LiErylARsC9I66j6fnVDdDjEPqur+E2MSjV56NGuIkJKC7wFV93/40I7ej7K
	 Pjn0T+h43XeHXlsqch6Rbn1dDIPgcMqo+ZkJOSFXduE9zoj5615sRjtZS5jDmmQvk8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=87.98.184.141
Received: from 9.mo561.mail-out.ovh.net (9.mo561.mail-out.ovh.net [87.98.184.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70EFC606A68F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 14:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70EFC606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director4.ghost.mail-out.ovh.net (unknown [10.110.43.105])
	by mo561.mail-out.ovh.net (Postfix) with ESMTP id 4k15Xv5vfnz5vv0
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 14:19:27 +0000 (UTC)
Received: from ghost-submission-5ff4cb4fd7-94qxv (unknown [10.110.58.234])
	by director4.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 2CF68C22FB;
	Fri,  1 Jan 2027 14:19:27 +0000 (UTC)
Received: from axos-project.com ([37.59.142.96])
	by ghost-submission-5ff4cb4fd7-94qxv with ESMTPSA
	id 05kaO+61N2uhWwYA2SdpGw
	(envelope-from <ardox@axos-project.com>); Fri, 01 Jan 2027 14:19:27 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-96R001284c8fa5-76b7-4cec-bc6d-d76732c76ec8,
                    C0AE4B5A74269D7861B7958D6CE7F1C8C7669332) smtp.auth=ardox@axos-project.com
X-OVh-ClientIp:78.123.62.154
From: Adrian Arjoca <ardox@axos-project.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Adrian Arjoca <ardox@axos-project.com>
Subject: [PATCH v4 0/5] HID/IIO: Support Shinetech ASUS HPD sensor and harden hid-sensor-prox
Date: Fri,  1 Jan 2027 15:19:34 +0100
Message-ID: <20270101141939.61434-1-ardox@axos-project.com>
X-Mailer: git-send-email 2.56.1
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
x-ovh-tracer-id: 13109697043127462634
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGcR+lxcFPChHS2VlPcHXIv8REg90AJ+vGvKBsJqQaJY7AY5RRj1Qc+Hke+BYrzQsl6+zz29dzC4/YXBhp+LnMPsq4e2zDUxus2x997VotpU5MCra7e8rIVUTrSvUfi/Lremi9eZ9+amAykNoI3R+j7gK5twa6itZMz8oTN6d5+YMuH+0xDDGCLAqB3xYVBfqGOvGnNy2IqTZHvNdQ3cums61cAEwmYjZa2qxDIIuB1n+7qPRXsddg5njzugdVXg0gkYb5ZEAR8/7f3xmuiL8QUDdmACsSssPkG6x2dsTNI1LcuLW0KfrEji9u6SDlkO1tajemcg3aVdesUtb5jr+wrRR6uZi0y8pvPffEqbB8Z5EpelZlUNZGZpyOsP9+wVCAFCEAvR8Z/kQObOmqGw5y1AbtfOklYurdIKzG3aubO9ode1sr7aqgYLHX9DJO/dx2Fe0aqWcUwOXpdYK/VdXZmqsBFVfwotRxrq0RVHTKxndrgnGT+N6373w+ctL1ODQt3sp/ooqgjgSxtcrhybmtCD1Mccj6wHagEEAcTfWoKMdZMomrUCj+McQpgGiCkde5j6EqG5/PMBfNr2NqByKL0lDUPdhq2v47GyezIbtc7YnSCNeIRHRTIy0b3O1DnIet2ogun3+nLasTf6huuW72dBbjqfb62b1h4Mljl4Do0zw
DKIM-Signature: a=rsa-sha256; bh=saqowy+DBqK2ZVLtAh3BY6SPSkTAxtrKiyezY5qdVtI=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1798813167; v=1;
 b=FQZfglSSt2ZIBBWyIRYADsQ1ILJEnKb0unPkwhIAWnWwZqAQQ/jZCemNiSZY6II3TvdGRBGW
 N+NYP2Hbfa4/R6tpLxLYS0o1DVq4GZEYm/3vrgxuiB1/LDsm449qJ+tymEkX7yFWoi4v5BvNPGG
 6aNY22ZU25Wnl3foYP4xznopy3z4U3iczt8jPfjhPxcwf2eRZ21admwXC+ipcC4C3Lx/Qln/Bmg
 pqISLKeJOPJwm6CcJsolH2mC5k78uyBFXhFxK0gTKliteXo8WiGd17jxtj+KyecXh0M8WO35Okx
 7361ibG/otW7JocRQ4RTrwZbzeDbkwBD+U2OexNTVDj9A==

This series enables Human Presence Detection (HPD) on laptops equipped
with the Shinetech ASUS FHD webcam sensor hub (3277:0059), such as the
ASUS Zenbook S 16 (UM5606GA), and fixes several general issues in
hid-sensor-hub and hid-sensor-prox uncovered during bring-up:

1. Refactor sensor_hub_raw_event() into smaller helpers (no functional
   changes) as a precursor to the Ordinal 1 / NullState fix.
2. Filter HID NullState out-of-range sentinels and fall back to Ordinal 1
   fields when top-level fields report zero/invalid values.
3. Patch the 0-based enum logical bounds in the Shinetech 3277:0059 report
   descriptor to match its 1-based firmware values.
4. Handle signedness and alignment in hid-sensor-prox, and expose a
   per-channel nodataval sysfs attribute (in_proximity*_nodataval /
   in_distance*_nodataval) for HID NullState sentinels.
5. Expose human presence transitions as standard IIO threshold events
   with userspace enable and threshold value controls, preserving and
   restoring the configured threshold across suspend/resume.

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
  in_proximity*_nodataval (documented alongside in_distance*_nodataval
  in Documentation/ABI/testing/sysfs-bus-iio).
- Patch 5 (hid-sensor-prox threshold): drop the hardcoded 1200 mm default
  threshold; expose human presence transitions as IIO threshold events
  (IIO_EV_TYPE_THRESH / IIO_EV_DIR_EITHER) with standard userspace
  enable and threshold value controls, while keeping PM suspend/resume
  restoration of the userspace-configured threshold.

Changes in v3:
- Patch 3: Clamp out-of-range NullState readings to attr->logical_maximum
  for HID_USAGE_SENSOR_HUMAN_PROXIMITY (keeping 0 for HUMAN_PRESENCE and
  HUMAN_ATTENTION) in both prox_read_raw() and prox_capture_sample(), and
  update the commit message accordingly.
- Patch 4: Use pm_runtime_force_suspend() and pm_runtime_force_resume()
  for the system sleep PM callbacks to avoid redundant suspend/resume on
  already runtime-suspended devices (keeping the runtime PM callbacks
  separate since pm_runtime_force_*() are system-sleep helpers).

Changes in v2:
- Drop the pending buffer locking patch (already addressed by Lee Jones's
  "HID: sensor-hub: Serialise synchronous read teardown under data->lock").
- Add Fixes tag to the Ordinal 1 / NullState patch and restore block
  comment formatting in hid-sensor-hub.c.
- Clarify in the commit message that out-of-range NullState readings are
  reported as 0 in IIO read_raw and buffers.
- Use guard(mutex), devm_mutex_init(), dev_dbg(), min(), early returns in
  PM callbacks, and express sub-meter unit resolutions in mm in
  hid-sensor-prox.c.
- Use full legal name in From and Signed-off-by.

Adrian Arjoca (5):
  HID: hid-sensor-hub: Refactor sensor_hub_raw_event() for readability
  HID: hid-sensor-hub: Support Ordinal 1 fallback and filter NullState
    values
  HID: hid-sensor-hub: Fix 1-based enum bounds on Shinetech ASUS HPD
    sensor
  iio: light: hid-sensor-prox: Handle signedness, alignment, and expose
    NullState nodataval
  iio: light: hid-sensor-prox: Expose presence as IIO event with
    threshold controls

 Documentation/ABI/testing/sysfs-bus-iio |  13 +
 drivers/hid/hid-sensor-hub.c            | 362 ++++++++++++++---
 drivers/iio/light/hid-sensor-prox.c     | 505 +++++++++++++++++++++++-
 3 files changed, 807 insertions(+), 73 deletions(-)

-- 
2.56.1

