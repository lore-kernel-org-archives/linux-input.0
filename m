Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.84.188.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986577;
	b=Wab62jYdQTchfbnN/VaDk0NKDwTs7bDJFX+olc5fIAaC7I+SPiTzmk2ZKxcYAh80sUfq
	 QWivG7K6m4QZAvCFprBzL1pWUYvBNwCAqIaarlN6mUnB7di8nz2xCXDWK0EVax3Nkk7bk
	 XvNeT51tlo0Vh5zBPu1T2+HPtEe2XDgR2aVtVzk7sSfJZ66CyGo53Uf9EEn+jB47TwF5r
	 GIfreFUZyA/i05soue2OdWrXGlFFtllqdjtV5ov2nA+TEM7vlSShRPJnxjyO6HVS6+iJm
	 /ELMUEaGCCUfuY700NjRcOtrO3qyHDJ607EsOuwx2R40TX3j2yU8d4NIZlnzMdYgT8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986577;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S9qVRlykqh7mY7BIBpQCe5WR7IUs4eI86YzwhS9rnag=;
	b=xWc8NQ60sul3Al9e055FM4QHdu9+PhntGWo6hExpw0Ek2OINWxBNnmpQfO45967Zlj2n
	 9z4FpbExq7AGuTOM3a4Zid0PZWgvHr4U7tXtbWuZ6tbsk5wTxcr6QXn3Aa0X8jZjq3KIc
	 ea3IYF+llnK0vz7eR9MONbCXcY4wrXmVGalGGAyCOO2YTMyg1xaDWc4TQr+t0Swicn5Vo
	 ALsPbLpGG91HU5PxsvJC/JXc4vyw+tFAOhCh3z1SioUYuVibiyzOA9qG4Bkj/LLczaaRK
	 1c++qOhcpgz+OsLG6fHB1PADo70nBUbRR6uvE3/ZL8wnNUVE4kCHHAQMOlUvNCrSJVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=badrani.xyz;
	spf=pass smtp.mailfrom=badrani.xyz;
	dkim=pass header.d=badrani.xyz header.i=@badrani.xyz header.a=rsa-sha256 header.s=smtpsecbytechcom header.b=VtDFIIwM;
	arc=none smtp.remote-ip=62.84.188.63
Received: from smtp.secbytech.com (smtp.secbytech.com [62.84.188.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC847606A333
	for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 00:42:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC847606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=badrani.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=badrani.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=badrani.xyz header.i=@badrani.xyz header.a=rsa-sha256 header.s=smtpsecbytechcom header.b=VtDFIIwM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=badrani.xyz;
	s=smtpsecbytechcom; t=1797986575;
	bh=59i6kW3VqFcMAzwxPT1v6XW6I5YKxom1Yl1wftIuHdA=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:From;
	b=VtDFIIwMjhrVrP314XyYTHJsDCmva+l59DYniJJkQJT5Ieh8kKC1o2TZH20M1IiqH
	 0Ex15u6hiCzTD3XneMuHWGjvPqGDlIOIvujFtM8KNSIEjlxFqt+SrH5fK0sz17N7ID
	 NEjT5XBMMAphRkw02idME3mEwb9J16keCDfcMEVAg7sHTw5QZ40m8sNaWABj4nwxIY
	 UUH60UN/PSDIiwo47zCy33Ag1DER05JDmUtJJIpb75AAPMbakM4Wq23iNW9kk5Cses
	 uokjVBpFS4oXAR2I8fvywN0hxiE7IYIXQhYwptBlv6aGqBMcD6FOdJWxGNg9trD14E
	 s/Tz8oP5mAPWA==
Received: from fedora (ipservice-092-209-169-233.092.209.pools.vodafone-ip.de [92.209.169.233])
	by smtp.secbytech.com (Postfix) with ESMTPSA id 4jvCrt562Dz3x25;
	Wed, 23 Dec 2026 01:42:54 +0100 (CET)
From: Iheb Eddine BADRANI <ihebeddine@badrani.xyz>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	Iheb Eddine BADRANI <ihebeddine@badrani.xyz>
Subject: [PATCH 4/4] selftests/hid: add test for Lenovo Yoga Pro 7a Force Pad (04F3:3355)
Date: Wed, 23 Dec 2026 01:42:31 +0100
Message-ID: <20261223004231.74857-5-ihebeddine@badrani.xyz>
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

Add a selftest for the Elan Force Pad (04F3:3355) found on the Lenovo
Yoga Pro 7a Gen 11.

The test verifies that the multi-application device correctly isolates
its report collections into separate Mouse, Touchpad, and Stylus input
devices, and that the Touchpad device handles Precision Touchpad events.

Signed-off-by: Iheb Eddine BADRANI <ihebeddine@badrani.xyz>
---
 .../selftests/hid/tests/test_multitouch.py      | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/tools/testing/selftests/hid/tests/test_multitouch.py b/tools/t=
esting/selftests/hid/tests/test_multitouch.py
index 789734011..54527a472 100644
--- a/tools/testing/selftests/hid/tests/test_multitouch.py
+++ b/tools/testing/selftests/hid/tests/test_multitouch.py
@@ -2163,6 +2163,23 @@ class Testelan_04f3_313a(BaseTest.TestPTP):
         )
=20
=20
+class Testelan_04f3_3355(BaseTest.TestPTP):
+    def create_device(self):
+        return PTP(
+            "uhid test elan_04f3_3355",
+            max_contacts=3D5,
+            input_info=3D(BusType.I2C, 0x04F3, 0x3355),
+            rdesc=3D"05 01 09 02 a1 01 85 01 09 01 a1 00 05 09 19 01 29 02=
 15 00 25 01 75 01 95 02 81 02 95 06 81 03 05 01 09 30 09 31 15 81 25 7f 75=
 08 95 02 81 06 75 08 95 05 81 03 c0 06 00 ff 09 01 85 0e 09 c5 15 00 26 ff=
 00 75 08 95 04 b1 02 c0 06 00 ff 09 01 a1 01 85 53 09 01 95 29 75 08 81 06=
 85 0d 09 c5 15 00 26 ff 00 75 08 95 04 b1 02 06 02 ff 06 02 ff 85 70 09 c8=
 15 00 26 ff 00 75 08 95 04 b1 02 85 71 09 c9 96 62 00 75 08 b1 02 85 72 09=
 ca 95 42 75 08 b1 02 85 63 09 cb 95 40 75 08 b1 02 06 00 ff 06 00 ff 85 0c=
 09 c6 96 62 00 75 08 b1 02 85 0b 09 c7 95 82 75 08 b1 02 c0 05 0d 09 05 a1=
 01 85 52 05 09 09 01 15 00 25 01 75 01 95 01 81 02 75 01 95 02 81 03 06 00=
 ff 09 c8 75 01 95 01 81 02 05 0d 09 54 25 0f 75 04 95 01 81 02 75 08 81 03=
 05 0d 09 56 15 00 25 64 55 0c 66 01 10 47 ff ff 00 00 27 ff ff 00 00 75 10=
 95 01 81 02 05 20 0a 94 04 27 00 08 00 00 55 01 66 01 01 47 00 08 00 00 75=
 10 95 01 81 02 55 00 65 00 45 00 05 0d 09 22 a1 02 09 47 09 42 15 00 25 01=
 75 01 95 02 81 02 75 01 95 02 81 03 09 51 25 05 75 04 95 01 81 02 05 01 09=
 30 15 00 26 11 12 35 00 46 6c 39 55 0d 65 11 75 10 95 01 81 02 09 31 26 49=
 0b 46 f0 23 46 f0 23 81 02 05 0d 27 00 08 00 00 55 01 66 01 01 66 01 01 47=
 00 08 00 00 75 10 95 01 09 30 81 02 55 00 65 00 45 00 c0 05 0d 09 22 a1 02=
 09 47 09 42 15 00 25 01 75 01 95 02 81 02 75 01 95 02 81 03 09 51 25 05 75=
 04 95 01 81 02 05 01 09 30 15 00 26 11 12 35 00 46 6c 39 55 0d 65 11 75 10=
 95 01 81 02 09 31 26 49 0b 46 f0 23 46 f0 23 81 02 05 0d 27 00 08 00 00 55=
 01 66 01 01 66 01 01 47 00 08 00 00 75 10 95 01 09 30 81 02 55 00 65 00 45=
 00 c0 05 0d 09 22 a1 02 09 47 09 42 15 00 25 01 75 01 95 02 81 02 75 01 95=
 02 81 03 09 51 25 05 75 04 95 01 81 02 05 01 09 30 15 00 26 11 12 35 00 46=
 6c 39 55 0d 65 11 75 10 95 01 81 02 09 31 26 49 0b 46 f0 23 46 f0 23 81 02=
 05 0d 27 00 08 00 00 55 01 66 01 01 66 01 01 47 00 08 00 00 75 10 95 01 09=
 30 81 02 55 00 65 00 45 00 c0 05 0d 09 22 a1 02 09 47 09 42 15 00 25 01 75=
 01 95 02 81 02 75 01 95 02 81 03 09 51 25 05 75 04 95 01 81 02 05 01 09 30=
 15 00 26 11 12 35 00 46 6c 39 55 0d 65 11 75 10 95 01 81 02 09 31 26 49 0b=
 46 f0 23 46 f0 23 81 02 05 0d 27 00 08 00 00 55 01 66 01 01 66 01 01 47 00=
 08 00 00 75 10 95 01 09 30 81 02 55 00 65 00 45 00 c0 05 0d 09 22 a1 02 09=
 47 09 42 15 00 25 01 75 01 95 02 81 02 75 01 95 02 81 03 09 51 25 05 75 04=
 95 01 81 02 05 01 09 30 15 00 26 11 12 35 00 46 6c 39 55 0d 65 11 75 10 95=
 01 81 02 09 31 26 49 0b 46 f0 23 46 f0 23 81 02 05 0d 27 00 08 00 00 55 01=
 66 01 01 66 01 01 47 00 08 00 00 75 10 95 01 09 30 81 02 55 00 65 00 45 00=
 c0 06 00 ff 09 ca 75 08 95 00 81 03 05 0d 85 02 09 55 09 59 75 04 95 02 25=
 0f b1 02 85 07 09 60 75 01 95 01 15 00 25 01 b1 02 95 0f b1 03 05 0e 09 01=
 a1 02 09 23 85 09 15 00 25 64 35 00 45 00 55 00 65 00 75 08 95 02 b1 02 c0=
 05 0d 85 08 09 b0 35 6e 46 a0 00 66 01 01 15 01 25 03 95 01 75 02 b1 02 75=
 0e b1 03 85 06 09 c5 15 00 26 ff 00 26 ff 00 75 08 96 00 01 b1 02 c0 05 0d=
 09 0e a1 01 85 03 09 22 a1 00 09 52 15 00 25 0a 75 10 95 01 b1 02 c0 09 22=
 a1 00 85 05 09 57 09 58 75 01 95 02 25 01 b1 02 95 0e b1 03 c0 c0 05 0d 09=
 01 a1 01 85 12 35 00 09 20 a1 00 09 42 09 44 09 45 09 3c 09 5a 09 32 15 00=
 25 01 75 01 95 06 81 02 06 00 ff 09 44 09 5a 95 02 81 02 05 01 09 30 26 8c=
 23 46 6c 39 65 11 55 0d 75 10 95 01 81 42 09 31 46 f0 23 26 58 16 81 02 45=
 00 65 00 55 00 05 0d 09 30 75 10 26 00 10 81 02 06 00 ff 09 5b 16 00 80 26=
 ff 7f 75 10 81 02 05 0d 09 5b 17 00 00 00 80 27 ff ff ff 7f 75 20 81 02 06=
 00 ff 09 00 75 08 26 ff 00 15 00 81 02 05 0d 09 3b 81 02 65 14 55 0e 16 d8=
 dc 26 28 23 36 d8 dc 46 28 23 75 10 09 3d 81 02 09 3e 81 02 c0 06 00 ff 09=
 c6 85 11 96 80 0d 75 08 b1 02 c0",
+        )
+
+    def test_input_applications(self):
+        """Verify Mouse, Touchpad, and Stylus are isolated into distinct i=
nput devices."""
+        uhdev =3D self.uhdev
+        assert uhdev.get_evdev("Touch Pad") is not None
+        assert uhdev.get_evdev("Mouse") is not None
+        assert uhdev.get_evdev("Stylus") is not None
+
+
 class Testelo_04e7_0080(BaseTest.TestWin8Multitouch):
     def create_device(self):
         return Digitizer(
--=20
2.56.1

