Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.84.188.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986581;
	b=4HoSeQhaLywKQakr1ez2b3tVx+63xg24RdtZgPNNIPIN9KKfB6NCIz8rPR1pfi+6JwWN
	 pQkhqaXXItFbQn4MVvxztOzozBGov0HcMUwgWEgkAWsN94MfJCr/Uds2U5Krth2DhtT05
	 wM7xUcanmK3uDuqGsPaB7XZ5oTRKAKoIKul5wPIRbU+BMoDqBSzCehSTDzRPcjU2XnK0K
	 rw0qhFI5vX2Tw51WeX5mqqokzGKifCe2f01bWsJgkSbExGQiVyZqctx5CE+h/mdrE9bkM
	 9qaSkHjb97zBbcXr2GlEy0JFw6Z/0BaNZUx4y4ZIPMaWE0qqEf0N1W0Yq07rwfoy2Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986581;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eCPVA3v0PXlWbe6fcojIiGwuEGLQyD4fgSsAXO6FbvE=;
	b=MqJkHdqPrDppJ79pI1f9a3+FhPIze1J0yZ2MsmU/ZKbkNnmB7jsuZ68RJEFgewK5c/Dp
	 YFrzXxhozXsDasDAjpoh0NCBa+WNEgzhtRh9GdSARjvl+Owf/xU/56EGd6e89pVAwAX27
	 Q3Q7rIiRsvCQ9XTd26dTAKbbtXYvYWotS4/xwDfyocJf6xlRCBOkjJdcrPLsviyO24z3R
	 Z+MvzIJYXWWB1ntHqE6e4UJNtsvFyp5oQ4BhkRzxiMCwSgzDTeDqDypYS+RiEncmJ5Avv
	 TQSEGKg4NClLk2TtuVv7UZXTc3HWEOhB7IjnL20w1m0gzFd0O3EVkH+b7LVJ3yDsF6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=badrani.xyz;
	spf=pass smtp.mailfrom=badrani.xyz;
	dkim=fail reason="signature verification failed" header.d=badrani.xyz header.i=@badrani.xyz header.a=rsa-sha256 header.s=smtpsecbytechcom header.b=hUnyQpSn;
	arc=none smtp.remote-ip=62.84.188.63
Received: from smtp.secbytech.com (smtp.secbytech.com [62.84.188.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2CB8606A337
	for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 00:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2CB8606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=badrani.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=badrani.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=badrani.xyz header.i=@badrani.xyz header.a=rsa-sha256 header.s=smtpsecbytechcom header.b=hUnyQpSn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=badrani.xyz;
	s=smtpsecbytechcom; t=1797986572;
	bh=cqIKDU6SL8i+WvxEi2jxhesUbAFc1p6eExKBYwOcyF4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:From;
	b=hUnyQpSntVjrP4osoTr72AOHqszQH25VHxpmeCtoNbiB5O7zJUU7QBtho2Hnf6UL3
	 DGs8b0+a3XHWhCobcaXGdoBdlQQ9stkNFAjK3RxAQRDECGeb+50Z8kuOIV970+8Bmi
	 1KCWyHcNZzaAH6ow8EHpdDxUmQC8TdbnUYjOAOZYXksUMpsBgsqLlPetJbzZKeQ9jo
	 01Uy4LxeVOfEK08K8ef79nmhgfy/e2HKKUDQcySNNm5Lor4LwP1LsHlZnlOL2Pe107
	 L4Lmfww7CGMyuUhBEpZ3VsRy3pIcPI+ex8EepG4xMBAZAgQzgqDdjzhrhmtHTvFIP+
	 l4Zrz4QuOScyQ==
Received: from fedora (ipservice-092-209-169-233.092.209.pools.vodafone-ip.de [92.209.169.233])
	by smtp.secbytech.com (Postfix) with ESMTPSA id 4jvCrr1qgDz3x25;
	Wed, 23 Dec 2026 01:42:52 +0100 (CET)
From: Iheb Eddine BADRANI <ihebeddine@badrani.xyz>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	Iheb Eddine BADRANI <ihebeddine@badrani.xyz>
Subject: [PATCH 2/4] HID: multitouch: handle HID_DG_DIGITIZER application collections
Date: Wed, 23 Dec 2026 01:42:29 +0100
Message-ID: <20261223004231.74857-3-ihebeddine@badrani.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223004231.74857-1-ihebeddine@badrani.xyz>
References: <20261223004231.74857-1-ihebeddine@badrani.xyz>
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

When export_all_inputs is false, mt_input_mapping() ignores fields from
collections outside its application whitelist. While HID_DG_PEN is
whitelisted, HID_DG_DIGITIZER (0x000d0001) is omitted, silently dropping
digitizer collections on devices using default class export policies.

Additionally, mt_input_configured() lacks a case for HID_DG_DIGITIZER,
causing it to fall through to default and append an "UNKNOWN" suffix to
the input device name.

Whitelist HID_DG_DIGITIZER in mt_input_mapping() and add it to the
handled applications switch in mt_input_configured() alongside
HID_DG_PEN.

Signed-off-by: Iheb Eddine BADRANI <ihebeddine@badrani.xyz>
---
 drivers/hid/hid-multitouch.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/hid/hid-multitouch.c b/drivers/hid/hid-multitouch.c
index 9587465c1..29659c939 100644
--- a/drivers/hid/hid-multitouch.c
+++ b/drivers/hid/hid-multitouch.c
@@ -1522,6 +1522,7 @@ static int mt_input_mapping(struct hid_device *hdev=
, struct hid_input *hi,
 	if (!td->mtclass.export_all_inputs &&
 	    field->application !=3D HID_DG_TOUCHSCREEN &&
 	    field->application !=3D HID_DG_PEN &&
+	    field->application !=3D HID_DG_DIGITIZER &&
 	    field->application !=3D HID_DG_TOUCHPAD &&
 	    field->application !=3D HID_GD_KEYBOARD &&
 	    field->application !=3D HID_GD_SYSTEM_CONTROL &&
@@ -2004,6 +2005,7 @@ static int mt_input_configured(struct hid_device *h=
dev, struct hid_input *hi)
 	case HID_GD_WIRELESS_RADIO_CTLS:
 	case HID_GD_SYSTEM_MULTIAXIS:
 	case HID_DG_PEN:
+	case HID_DG_DIGITIZER:
 		/* already handled by hid core */
 		break;
 	case HID_DG_TOUCHSCREEN:
--=20
2.56.1

