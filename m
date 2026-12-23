Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.84.188.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986576;
	b=sqFfGKeNhaENDykQUhecHiHgTwU3+IRtlQbc847n+UgeX61ChQJBatXoJEGefrBzJPRJ
	 C9N4FvWplWkDBXxlRGIJ986f3lEy7hC1ftbnplvm0U8BGdF5FBMaAoyipNPGhWZMehOmQ
	 bvVuK79Mv1j3hQ92yEErVnV5TFwOxtGUY8IrM+caFfVBk5LRbp6q1VV5w0FF7lPjXI47q
	 k1SxL/XbGjlt3jpQkBOCzoUMsma2HxsxCXGV06NXe6JPaZKeybLuPrl3EudJrX6uy8RkE
	 UrPtx3Q4EVnyNo4lscah0HJarzTpBNJG2XWET/NuwZh5k8/gqxgufCTanCngfIYWcQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986576;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=reQPN6v+fioPm+3upmzSOwRsNyxC3ETqjRxthV7dUlc=;
	b=CrI0ysqZS3jZ2lADjjcjd0OWjUu/LBEIDZDrriySAWeuq8BX9Fab0U3KB6UxMGhZJf/M
	 7/U3sJnM/B9RKQY5K4l5oOCLdOG0696ynVQLD3T1MARamtOWH1lRl/n1x0SwtySoNgc11
	 LPk9jRMI3XpcpPiksxak8nKcf+QrjV5kGzuofh0oMO5GW0F/kiKoChVsTDfXLVKiEvr2o
	 ce966ucWkNvdyh19LGBSZCGfQ5ImkuNckgzGEKnrnUQk1wTBGUDVTpTlv1+Zdkz7qiBOj
	 d+NPJaDTqRhCaLdZ3/00njRz/Tqh2KSOZGOEoE42xLhiVNmotpRoKnSqsZy+e5NnsJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=badrani.xyz;
	spf=pass smtp.mailfrom=badrani.xyz;
	dkim=fail reason="signature verification failed" header.d=badrani.xyz header.i=@badrani.xyz header.a=rsa-sha256 header.s=smtpsecbytechcom header.b=Oc+6L79g;
	arc=none smtp.remote-ip=62.84.188.63
Received: from smtp.secbytech.com (smtp.secbytech.com [62.84.188.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C63D606A333
	for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 00:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C63D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=badrani.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=badrani.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=badrani.xyz header.i=@badrani.xyz header.a=rsa-sha256 header.s=smtpsecbytechcom header.b=Oc+6L79g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=badrani.xyz;
	s=smtpsecbytechcom; t=1797986567;
	bh=UTOgLH0A2deUyNzmj5qqk4xgwSULbzItqSA46RDu2bg=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:From;
	b=Oc+6L79gFJWzOWBo9FVPeClV82LrVDhDmS+llJjwX1xIG9xsN7yAwJjKf0TTLDrzc
	 LLWlNEZzlD5stAo3PzsW2/B/DuqlDJlYv1zaqSGqT5SDjGnMwogmKkYBLitFSGF6Iz
	 wYxrGnjUJzGASRAadM//C/wQsgRIfjYc5EcvwQJGYfTvTrp7174g3mJI3Rk6BIrRZG
	 7WnedNvtOnCAbmreDQXd8egB4Zn/HDCt+raQnHODfFcP4TBA8Xs4Zzy9baD+x/dQY9
	 xfXG7E6w5xcvWeherwNy2gBhP/PtRzF7y+QN2x3gGRUGCdOWlNEGXB9vUDzqyBPROQ
	 dthu0A4uTHUkA==
Received: from fedora (ipservice-092-209-169-233.092.209.pools.vodafone-ip.de [92.209.169.233])
	by smtp.secbytech.com (Postfix) with ESMTPSA id 4jvCrk6ST5z3x25;
	Wed, 23 Dec 2026 01:42:46 +0100 (CET)
From: Iheb Eddine BADRANI <ihebeddine@badrani.xyz>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	Iheb Eddine BADRANI <ihebeddine@badrani.xyz>
Subject: [PATCH 0/4] HID: multitouch: add support for Lenovo Yoga Pro 7a Force Pad (04F3:3355)
Date: Wed, 23 Dec 2026 01:42:27 +0100
Message-ID: <20261223004231.74857-1-ihebeddine@badrani.xyz>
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
Content-Transfer-Encoding: quoted-printable

Hi Jiri, Benjamin,

The Lenovo Yoga Pro 7a Gen 11 (15ASH11) features an Elan Force Pad
with integrated active pen support for the bundled Lenovo Yoga Pen
Gen 2. The controller is connected over I2C HID with ACPI companion
ID WACF2205:00 and device ID 04F3:3355 (vendor Elan, product 0x3355).
Despite Lenovo assigning a Wacom ACPI PNP ID (WACF2205), the underlying
hardware is an Elan Force Pad, which initially led users to report the
non-functional stylus on the linuxwacom issue tracker (#519).

Currently, the device suffers from two distinct problems:

1. Touchpad precision features (accurate contact count, clickpad buttons,
   and hovering) are disabled because hid-core fails to classify the
   device into HID_GROUP_MULTITOUCH_WIN_8 and falls back to MT_CLS_DEFAUL=
T.
   This occurs because the device's Win8 certification feature report
   (Report ID 0x06) omits the vendor usage page declaration (0xff00),
   leaving usage 0xc5 under the Digitizers page (0x0d). Because usage
   0x000d00c5 is non-standard in the HID Digitizer specification,
   altering the generic report descriptor scanner in hid-core would risk
   false positives on non-Win8 digitizers; handling it as a targeted
   device entry in mt_devices[] is the standard, safe approach.

2. The bundled pen produces no input events at all. The pen transducer
   reports under top-level application collection HID_DG_DIGITIZER
   (0x000d0001). Under MT_CLS_DEFAULT (export_all_inputs =3D false),
   mt_input_mapping() silently drops collections not in its application
   whitelist; while HID_DG_PEN is whitelisted, HID_DG_DIGITIZER was
   omitted. Furthermore, mt_input_configured() lacked a case for
   HID_DG_DIGITIZER and defaulted to appending an "UNKNOWN" suffix,
   while hidinput_allocate() lacked a case to assign a descriptive
   "Stylus" suffix under HID_QUIRK_INPUT_PER_APP.

This series resolves both issues with generic subsystem fixes and adds
device support and regression test coverage:

- Patches 1 and 2 provide generic fixes for any device exposing top-level
  digitizers as HID_DG_DIGITIZER:
  * Patch 1 maps HID_DG_DIGITIZER to the "Stylus" suffix in hid-input,
    matching HID_DG_PEN and userspace udev/libinput matching rules.
  * Patch 2 whitelists HID_DG_DIGITIZER in mt_input_mapping() and handles
    it in mt_input_configured() alongside HID_DG_PEN.
- Patch 3 adds an entry for 04F3:3355 with MT_CLS_WIN_8 under
  HID_GROUP_MULTITOUCH in mt_devices[], enabling Precision Touchpad
  features while preserving HID_QUIRK_INPUT_PER_APP to cleanly isolate
  Mouse, Touchpad, and Stylus into separate input devices.
- Patch 4 adds a selftest in tools/testing/selftests/hid verifying
  input device node isolation and PTP events.

Hardware Verification:
Tested on physical Lenovo Yoga Pro 7a Gen 11 (15ASH11) hardware.
Verified that all three input nodes are created:
  - "WACF2205:00 04F3:3355 Mouse"
  - "WACF2205:00 04F3:3355 Touchpad"
  - "WACF2205:00 04F3:3355 Stylus"
Verified 5-finger multitouch and clickpad buttons on the Touchpad node,
and verified absolute pen coordinates, tip pressure, hover, and barrel
buttons on the Stylus node.

Closes: https://github.com/linuxwacom/input-wacom/issues/519

Thanks,
Iheb

Iheb Eddine BADRANI (4):
  HID: input: assign 'Stylus' suffix for HID_DG_DIGITIZER application
  HID: multitouch: handle HID_DG_DIGITIZER application collections
  HID: multitouch: add support for Lenovo Yoga Pro 7a Force Pad
    (04F3:3355)
  selftests/hid: add test for Lenovo Yoga Pro 7a Force Pad (04F3:3355)

 drivers/hid/hid-input.c                         |  1 +
 drivers/hid/hid-multitouch.c                    |  6 ++++++
 .../selftests/hid/tests/test_multitouch.py      | 17 +++++++++++++++++
 3 files changed, 24 insertions(+)

--=20
2.56.1
