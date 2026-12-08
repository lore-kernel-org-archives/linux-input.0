Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759816;
	b=Pe1UpsFngc/8Rx+jTFPB0YVHnP+/glod7ZGdcs1c57U46bnl8gD8BtEoQjuBOKLlE0L4
	 CYzWrwesE4CGTGyx3uyfF8d7FQune5MVjzGWN5Na40q46LhOPuu5hbny+HqmGiSPwe8py
	 /CV516JTEI0K6H5j+KbsXKwVeYPYMjXE2515mY8gCFmDG9SERrYdyeAaihFDDs1Fs8gfc
	 XvdQwgPxia2wrMXf4DsvvSaM8EDpL/nlC3CkDq8gduk8BixLZd6SsF7zxqYzJ0AXRjxVi
	 mM4ieAZ/PQVdqGsJ0pFYgwot0bCzcXRfI1TjmJZJ2s3zvD1C3PCg1NV/2F8KAIwz8wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759816;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=d2Kijvmx+fr3rrdfI44b7BHz7YnTPpnVHh/AsZKynek=;
	b=XTjoHys0FyLivFENm3//+xWOBR9AZFTv6gUtWqxdMd+y3CUu+LuQDDOFxsl5ym5Fd+3M
	 gSBgFKK7rlYzaMfTcL99hJHUDVKff/8dSasE8gm2t1juQAbN1NNiq4e2w5mqPLi1iJ//S
	 UzYILL0fScECA0UAltFUxxrNyQjUV0Ki4CL867bp336gEYJLn7nAHGKmLThzIDUDAkDOI
	 Kkog4P1EpUUcHmyR7FLI2d11nLANqZpH0nWMte8bfO+Iu/BkWG89hbALJyqwGRLF7FFPL
	 Cja0euHzzHHtXshGwH8yLkxtz4j2RwpRPDVFufQkatzR8MRXdGs20yJFwtQFMnopD0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=omv8uCBg;
	arc=none smtp.remote-ip=109.224.244.16
Received: from mail-24416.protonmail.ch (mail-24416.protonmail.ch [109.224.244.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06F59606A31D
	for <linux-input@vger.kernel.org>; Tue,  8 Dec 2026 19:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06F59606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=omv8uCBg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796759814; x=1797019014;
	bh=d2Kijvmx+fr3rrdfI44b7BHz7YnTPpnVHh/AsZKynek=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=omv8uCBg3IhM75XNy38rIwck0p+bC0VHSZiM671hO+vM8zu/jCqJrz1cuyF+d8/l0
	 +2YWQ2c1AYTHhyJFqnetpBGHTTa24Mn1IerS0vUMAqRrN5jD3OSKO5h1yIuz8mQE8b
	 nQjn1vgwNGlveQvNfktuM7VZCzbFpbycGsnF2H0TUjWDfP6PrXjVAFKRV8MHXTcqKM
	 OT8E0lcvPT6jah5PKpZ5hAGyTsR92mfAdc8SR5G+NiNhbsvFfaZ7dlB9W+0211jxjD
	 YtpJuvKnF9qKnCkqgc65Y/4hRmtJmKRHbBwS5z8dDLyT4hYMuV+f7Xvn/3zzml4Ir+
	 2r+Ies+OUaCVw==
Date: Tue, 08 Dec 2026 19:56:47 +0000
To: jikos@kernel.org, bentiss@kernel.org
From: Benedek Faludi <faludibenedek@proton.me>
Cc: srimanachanta@gmail.com, linux-input@vger.kernel.org, Benedek Faludi <faludibenedek@proton.me>
Subject: [PATCH v2] HID: steelseries: Fix battery reading on Arctis Nova 5X
Message-ID: <20261208195633.186345-1-faludibenedek@proton.me>
Feedback-ID: 192294384:user:proton
X-Pm-Message-ID: 86dc2b20252ecbba4caa710ec971c140b07aa7db
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

The battery reading on the Arctis Nova 5X may incorrectly report 2% or 3%.

This is caused by reading the battery capacity from the wrong byte in
the full status packet. Read the battery capacity from the fourth byte
(data[3]) and the charging state from the fifth byte (data[4]) instead.

Additionally, only update the battery information when
sd->headset_connected is true. Before the headset is connected, the
status packet may contain inaccurate information, causing the driver to
report 0%.

Give the Nova 5X its own parser and device_info, as the other devices
share one Nova parser with a different status packet layout.

Fixes: 83e70ced0d16 ("HID: steelseries: Add support for Arctis Nova 5X and =
Nova 7 families")
Signed-off-by: Benedek Faludi <faludibenedek@proton.me>
---
Changes in v2:
- Give the Nova 5X its own parser and device_info, so the other devices
  using the Nova parser are not affected

Thank you Sriman for bringing this to my attention!

 drivers/hid/hid-steelseries-arctis.c | 38 +++++++++++++++++++++++++++-
 1 file changed, 37 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/hid-steelseries-arctis.c b/drivers/hid/hid-steelse=
ries-arctis.c
index df61fa33d4c6..566b75223bae 100644
--- a/drivers/hid/hid-steelseries-arctis.c
+++ b/drivers/hid/hid-steelseries-arctis.c
@@ -255,6 +255,34 @@ static void steelseries_arctis_nova_7_parse_status(str=
uct steelseries_device *sd
 =09}
 }
=20
+static void steelseries_arctis_nova_5_x_parse_status(struct steelseries_de=
vice *sd,
+=09=09=09=09=09=09     u8 *data, int size)
+{
+=09if (size < 2)
+=09=09return;
+
+=09switch (data[0]) {
+=09case 0xb0:
+=09=09if (size < 5)
+=09=09=09return;
+=09=09sd->headset_connected =3D (data[1] =3D=3D 0x03);
+=09=09if (sd->headset_connected) {
+=09=09=09sd->battery_capacity =3D data[3];
+=09=09=09sd->battery_charging =3D (data[4] =3D=3D 0x01);
+=09=09}
+=09=09break;
+=09case 0xb7:
+=09=09sd->battery_capacity =3D data[1];
+=09=09break;
+=09case 0xb9:
+=09=09sd->headset_connected =3D (data[1] =3D=3D 0x03);
+=09=09break;
+=09case 0xbb:
+=09=09sd->battery_charging =3D (data[1] =3D=3D 0x01);
+=09=09break;
+=09}
+}
+
 /*
  * Device info definitions
  */
@@ -296,6 +324,14 @@ static const struct steelseries_device_info arctis_nov=
a_7_info =3D {
 =09.parse_status =3D steelseries_arctis_nova_7_parse_status,
 };
=20
+static const struct steelseries_device_info arctis_nova_5_x_info =3D {
+=09.sync_interface =3D 3,
+=09.async_interface =3D 5,
+=09.capabilities =3D SS_CAP_BATTERY,
+=09.request_status =3D steelseries_arctis_nova_request_status,
+=09.parse_status =3D steelseries_arctis_nova_5_x_parse_status,
+};
+
 /*
  * Headset wireless status and battery infrastructure
  */
@@ -702,7 +738,7 @@ static const struct hid_device_id steelseries_arctis_de=
vices[] =3D {
 =09  .driver_data =3D (unsigned long)&arctis_9_info },
 =09{ HID_USB_DEVICE(USB_VENDOR_ID_STEELSERIES,
 =09=09=09 USB_DEVICE_ID_STEELSERIES_ARCTIS_NOVA_5_X),
-=09  .driver_data =3D (unsigned long)&arctis_nova_info },
+=09  .driver_data =3D (unsigned long)&arctis_nova_5_x_info },
 =09{ HID_USB_DEVICE(USB_VENDOR_ID_STEELSERIES,
 =09=09=09 USB_DEVICE_ID_STEELSERIES_ARCTIS_NOVA_7),
 =09  .driver_data =3D (unsigned long)&arctis_nova_7_info },
--=20
2.56.1


