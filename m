Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796098389;
	b=4HpS4o+qMVTtZoXE8ALXNnK9BU8aRRrP9PHacsmd+mEH99NecGUQsMYF7j7osEFXouF7
	 U+KZDcfypqAhbE+WB6MXIAGz9s0PPnJ+9ysumGMzaq/w9tsYnMjuBUmB7MBjzm109pzQ2
	 BoiGuf+NGjT8Ou3UOldGqrjf6d24gMJv/UCx8+4dYSW0fA7MMAu9jB7APl/USSjZxXl/6
	 CR5T05c8aAu041/2VjDhl5uCIvByq+iSpfLiiZ44RIJCiDOgW/kKRGopurmDs8F5CP+l1
	 JkNqg9saj0UOmsMEwI8C0ubU9uZqXj0zHUc+AmRQ4fwoxZ/4aq5Opi4AZk48mrI4wEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098389;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 X-Mailer:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=XeLuc+LcmdKGqEJG0FAea8CgSVVuxa08jQQWrVLyyh8=;
	b=b6IuV4sda0oLlGkSv7j0p/jxiwxPofgd5TP0Xw4JUxWdYz1T4jExML1ygyRpMzmrWjk2
	 BQTxk/5EOkdbXRNFGwKaoJ8O9wfqaRXi+gWM4ufNDSFKkfHauMEN2Kx37KknwP9aCWPwb
	 7m6umPwBT24x98RQF4PPQqJN+ifY5A3DjapGIYXxUt2Pu/dv1S+YdM28DjMm4YBrhZDoh
	 ZnYrXFFmC6XMJa6gqBw+Tq2YhKlilBSIPjl9RJdAP0oKci6WnjLnnUziVdn8c24NbkmHF
	 MV76xguPCjg2V/hbxzzl/bk3I1TEPVikVCKF4YAD6+nbexkKhmgjP63A4Zyqu/wtF8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fqwqf.xyz;
	spf=pass smtp.mailfrom=send.fqwqf.xyz;
	dkim=pass header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=Ta3isTy3;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=bwsEulZD;
	arc=none smtp.remote-ip=23.251.234.57
Received: from e234-57.smtp-out.ap-northeast-1.amazonses.com (e234-57.smtp-out.ap-northeast-1.amazonses.com [23.251.234.57])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA7CA606A31A;
	Tue,  1 Dec 2026 04:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA7CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=Ta3isTy3;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=bwsEulZD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=fqwqf.xyz; t=1796098388;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=0iEqfYwoyaOgG+Cw050DaGwte6MA1xthbe/VSpvosO0=;
	b=Ta3isTy3e5YPirJclWUymaNfGt0/TbhsoP+4etSiDhh//r7NIt6hKb4HmYHbKk1l
	vmcWHhELeN+7eeU6saG8CaIbxQOHP4205bmE28iOEuNnKzFQJuXOVrBoisquzNMNR+K
	UsDd6/6oN9olfbXgDuA0xYzFcwmHJGla6DOOkloM=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796098388;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=0iEqfYwoyaOgG+Cw050DaGwte6MA1xthbe/VSpvosO0=;
	b=bwsEulZDcc5a8uXqbBb2sHD9/EdVu6gPtw/PE7oW1eVtNUi1jVuvp2UzrGEmG6iz
	1dDGrM5IKEoX4bKqK7Ro3yPxnw41cqjnEYxKOF+Ocdk7FFnEAGEuWWgWdCQ4PEtz1z3
	/XYaYXU8DodElr4pZUB5aausIQ6Fau1WqRwZMbpU=
In-Reply-To:
 <010601a22fcab279-8d1e3d0c-e1a6-41ab-8841-3108078d406a-000000@ap-northeast-1.amazonses.com>
References:
 <010601a22fcab279-8d1e3d0c-e1a6-41ab-8841-3108078d406a-000000@ap-northeast-1.amazonses.com>
X-Mailer: git-send-email 2.53.0
From: Jizhou Tong <fqwqf@fqwqf.xyz>
To: Jingyuan Liang <jingyliang@chromium.org>
Cc: jikos@kernel.org, bentiss@kernel.org, dmitry.torokhov@gmail.com, 
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
	daleyo@gmail.com, broonie@kernel.org, u.kleine-koenig@baylibre.com, 
	linux-spi@vger.kernel.org, devicetree@vger.kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Subject: [RFC PATCH v4 5/5] HID: spi-hid: support the Romulus13 QSPI
 touchpad
Message-ID: <010601a22fce71cf-33c861fc-712b-436c-8295-6785fc5e6111-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 1 Dec 2026 04:13:08 +0000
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
Feedback-ID: :1.ap-northeast-1.6BGMgStFQE7EJYq5syaCRzdneEHVt/+DAaGDrqUmDs9QLO4/SllUBZ3fHvnZ8rcAX/3IjUyTRgi5JFZsWrikFHwlPJqCkqEMlxDFM4JXh+ycxH/J5Tudg5bGdz6h4331g1L1EFsGR8kuYNfGLsrxz4Nym4YXoPcZxeVkrHry4Zx21n8vEVLEjc7s+OCM8PU9:1.ap-northeast-1.DTXDV/V9GPBWozcllKo8innbNB2qs2O/3F8XZSzd9ZM=:AmazonSES
X-SES-Outgoing: 2026.12.01-23.251.234.57

Add the Romulus13 touchpad's protocol identifiers and power timing to
the per-compatible data.

A reset loses its touchpad mode even when the =
descriptor CRC is unchanged.
Recreate the HID device after reset so hidraw =
clients such as iptsd reopen
it and reapply the mode without restarting the=
 service.

Wait for the reset response before scheduling the refresh worker=
 and
delay READY until the replacement HID device has been parsed. Preserve
the existing timeout recovery, locking and reset-attempt handling.

Signed-off-by: Jizhou Tong <fqwqf@fqwqf.xyz>
---
 drivers/hid/spi-hid/spi-h=
id-core.c | 15 ++++++++++-----
 drivers/hid/spi-hid/spi-hid-of.c   | 15 =
+++++++++++++++
 drivers/hid/spi-hid/spi-hid.h      |  2 ++
 3 files changed, 27 insertions(+), 5 deletions(-)

diff --git a/drivers/hid/spi-hid/spi-hid-core.c b/drivers/hid/spi-hid/spi-h=
id-core.c
index 49fb3b0a85e7a400065209a0be8208a6d9afa489..=
d0ef3e71069314feded929bbbd14dc14b2499fb7 100644
--- =
a/drivers/hid/spi-hid/spi-hid-core.c
+++ b/drivers/hid/spi-hid/spi-hid-core=
.c
@@ -281,8 +281,8 @@ static const char *spi_hid_power_mode_string(enum =
hidspi_power_state power_state
=20
 /*
  * Wait for the device descriptor =
response after reset; the device then takes
- * requests. Set READY here: =
the report descriptor check that normally sets it
- * needs power_lock, =
which callers hold.
+ * requests. Set READY here for devices that reuse =
their HID instance. Devices
+ * that rebind after reset become ready when =
the new HID instance is parsed.
  */
 static int spi_hid_wait_for_reset(str=
uct spi_hid *shid)
 {
@@ -295,7 +295,8 @@ static int =
spi_hid_wait_for_reset(struct spi_hid *shid)
 		return -ETIMEDOUT;
 	}
=20
-	set_bit(SPI_HID_READY, &shid->flags);
+	if (!shid->conf->rebind_after_res=
et)
+		set_bit(SPI_HID_READY, &shid->flags);
 	return 0;
 }
=20
@@ -423,6 +424,9 @@ static int spi_hid_resume(struct spi_hid *shid)
 			schedule_work(&shid->reset_work);
 			return -ETIMEDOUT;
 		}
+		/* Refresh recreates the HID device after a successful handshake. */
+		if (was_reset && shid->conf->rebind_after_reset)
+			return 0;
 		/* HID requests would fail while the device is not ready. */
 		if (!test_bit(SPI_HID_READY, &shid->flags))
 			return 0;
@@ -911,8 +915,9 @@ static void spi_hid_refresh_device(struct spi_hid =
*shid)
 				     (size_t)error);
 	}
=20
-	/* Same report descriptor, so no=
 need to create a new hid device. */
-	if (new_crc32 =3D=3D =
shid->report_descriptor_crc32) {
+	/* Some devices lose userspace-selected =
modes even with the same CRC. */
+	if (new_crc32 =3D=3D =
shid->report_descriptor_crc32 &&
+	    !shid->conf->rebind_after_reset) {
 		shid->reset_attempts =3D 0;
 		set_bit(SPI_HID_READY, &shid->flags);
 		return;
diff --git a/drivers/hid/spi-hid/spi-hid-of.c =
b/drivers/hid/spi-hid/spi-hid-of.c
index 5148b6b1dd536b5ef64aa5ec5b6489e908=
8b5ffe..7d3ce1fd8985f54aa781e0e5eac83e67b9faf135 100644
--- a/drivers/hid/spi-hid/spi-hid-of.c
+++ b/drivers/hid/spi-hid/spi-hid-of=
.c
@@ -62,6 +62,19 @@ static const struct spi_hid_of_data microsoft_g6_data=
 =3D {
 	.minimal_reset_delay_ms =3D 100,
 };
=20
+static const struct =
spi_hid_of_data romulus13_data =3D {
+	.conf =3D {
+		.=
input_report_header_address =3D 0x1000,
+		.input_report_body_address =3D =
0x1004,
+		.output_report_address =3D 0x2000,
+		.read_opcode =3D 0xeb,
+		.write_opcode =3D 0xe2,
+		.rebind_after_reset =3D true,
+	},
+	.post_power_on_delay_ms =3D 1000,
+	.minimal_reset_delay_ms =3D 300,
+};
+
 static int spi_hid_of_populate_config(struct spi_hid_of_config *conf,
 				      struct device *dev)
 {
@@ -176,12 +189,14 @@ static int =
spi_hid_of_probe(struct spi_mem *mem)
 }
=20
 static const struct =
of_device_id spi_hid_of_match[] =3D {
+	{ .compatible =3D "microsoft,=
romulus13-touchpad", .data =3D &romulus13_data },
 	{ .compatible =3D =
"microsoft,g6-touch-digitizer", .data =3D &microsoft_g6_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, spi_hid_of_match);
=20
 static const struct =
spi_device_id spi_hid_of_id_table[] =3D {
+	{ .name =3D =
"romulus13-touchpad", .driver_data =3D (kernel_ulong_t)&romulus13_data },
 	{ .name =3D "g6-touch-digitizer", .driver_data =3D =
(kernel_ulong_t)&microsoft_g6_data },
 	{ }
 };
diff --git =
a/drivers/hid/spi-hid/spi-hid.h b/drivers/hid/spi-hid/spi-hid.h
index e87d1cf05ec34c1258c293b4fd1d3f65e62692e5..2b2f62c83766d31ff0502bbd28a=
9a15fe18ddb2a 100644
--- a/drivers/hid/spi-hid/spi-hid.h
+++ b/drivers/hid/spi-hid/spi-hid.h
@@ -17,6 +17,8 @@ struct spi_hid_conf {
 	u32 output_report_address;
 	u8 read_opcode;
 	u8 write_opcode;
+	/* Reconnect hidraw clients when reset loses device-specific state. */
+	bool rebind_after_reset;
 };
=20
 /**
