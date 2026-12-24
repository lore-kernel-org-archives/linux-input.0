Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798098939;
	b=5Z1LHlSbUsyDhu1tzx2PL/VUSaQeoNisuqSCZJenyWAe457tO60A802d90l9WMmS8fGt
	 oqGMW9b8DXv6+S4b459GaBnaR+5AgOwjlbTHGT0FEEcVOOHmOCUp6He99nAcSd/8n/8E1
	 HdP3IkiF3ZQw/4AKP26euLegN4IOV/lNKHFV1BHA9wiU4ffw1BH3fLdjENPgdXqwRSciF
	 YyyX3hSOSTL+d3PHmqy2i5wR2qK8pl2dzNMbCCvNeiXq16Wiv79Cq1GuTYL7Shl/Adbwu
	 2ZoZukts3KZZAU1Ek8pqKhFF+GEywD/mQrFJH5G3RkhSu2DHc/s1OiXHfWXV0lDO3Xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098939;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bqWZAKNR58Hrlf29hgXsi0ymicu+bGhj8RdcXyvnbU4=;
	b=G5B8drbIjuwm1qvx0dbo5QwQ/0ykZPzfWNPfvQ9tdCZRYlCCn9AfIVpsqPFnZDsHwori
	 CUGmJNE7kOILLT8Tci6S8J2B4Ruq755UupQCk3hulR181zoVp5inbUO8A61Gcfcrha1OL
	 l0UgKnTJbbPEO1HeyWDM0dRcQD4awkfQq3M5i+d1uq35fK47LHfH9Fw6rMaNnUIjDGJJJ
	 Uz8w/11tV+rRKnfy3D22+Mj/1EejVneYe76EKkOAikZeBcchGoHegNn8A8uDrZCJdhe8+
	 KEMoQB8LHRXH+wVjXO89xulqYFIOTU3tda1SVrJVDhqnBHf9VsRl1k5j5jkQYMsBGqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lo+qw4FD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0EEC606A321;
	Thu, 24 Dec 2026 07:55:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lo+qw4FD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798098938;
	b=tNbZh9Z8vYTBgWBeztawSgXfdlMN7W7LhHAeb3yPQu3uMUaKe+yKiVe9dNhR1JZHmbxE
	 UFDXKK5ri/rSr6HSJ4FRzkv9gn1ZEX/UZ2IwCU/B7DpB99OpU+p8DDSfwMXQbbqcmCCp7
	 pChsGyGUazk4+4hwyE5qJSaFUo4+1aSSPnRjuEvvk9EspS9hMVwY86OBSisFDor/SrTNo
	 KiDnRa1QuCbouGCeDX894lt9q9ceFebe9mdMAMInBdkfR5tE0PlS8DcJdGXnyS+JfWcGU
	 PAy8n/Mvf48Yr3+wNaTuB9HT5tGIGZCuFFbTdQwZi2Arvb2I2NCyXyiUm6uC7dnJ/Gg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798098938;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bqWZAKNR58Hrlf29hgXsi0ymicu+bGhj8RdcXyvnbU4=;
	b=xN2R3U7PGyWmTDW8SZrCNYhMLSZCTAj4eoW6izDv9FiuGhGv+FWErUd+T2xrgDzY/UWe
	 Mi6Qka6Z/QMiKY61VtugZcxCDUGrOMw24T74otxM1ertntopBsVft+f3ywNw3xhJzPB26
	 N0a6oDSmO5Z3sThRNpFIFSa60fXM0LvF03bF2zWQllNUnX1pyF8t52mY6UJBJ037ywR12
	 jdcCmKMTqQo3bwNPa3KPHja4jr8TjwcXiJbUbBjRMchjhqzSKKgz08KEuppuMfwiS0Laj
	 aQtE41pfvfjYmbTo1w7fSX4itDaYSZmvxkWSUUwc+o8Zz3L4zYOvzxonIXR1VCUr1BQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C80361F000E7;
	Thu, 24 Dec 2026 07:55:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798098938;
	bh=bqWZAKNR58Hrlf29hgXsi0ymicu+bGhj8RdcXyvnbU4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lo+qw4FDTKEOfq7VzXGtFm93AiR7CkFL0B5WoOJv7CQ54GBAvRJSGDbAOiaWFz9St
	 vay2+IW/WBcXH+rhfOO+ccXEKkRZDO1rmqL2Yjtxqosth8WPa7/ot5k6RgwBkBRqsQ
	 SmU4VedpoYDoXvwHk53oA1EI6aaclGTfaFitgRCWKTl6SjkZWvwNlBJBPBscriQ5jX
	 9B/oYTv+1jtm76QShmvCeSsO0aZmgglwdNAX4CVYkvDZ5Ix2hNVHGIZDQMK1ZmZV1L
	 y9NxGgQbiuQl5lK8K+ZbsjPPSHZ0gVoWNDo8dEAFXnTHONRe0enNrw34D1lx+xpbZD
	 ys21/4laEvjsQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 50CDC57409;
	Thu, 24 Dec 2026 07:55:37 +0000 (UTC)
From: Peter Favrholdt via B4 Relay <devnull+linux.how.dk@kernel.org>
Date: Thu, 24 Dec 2026 08:55:37 +0100
Subject: [PATCH 2/2] selftests: hid: add test for Win8 PTP with 0x000d00c5
 certification blob
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261224-hid-win8-ptphqa-digitizer-page-v1-2-7b188e5f0fb5@how.dk>
References: <20261224-hid-win8-ptphqa-digitizer-page-v1-0-7b188e5f0fb5@how.dk>
In-Reply-To: <20261224-hid-win8-ptphqa-digitizer-page-v1-0-7b188e5f0fb5@how.dk>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Henrik Rydberg <rydberg@bitmath.org>, Shuah Khan <shuah@kernel.org>
Cc: linux-input@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Peter Favrholdt <linux@how.dk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798098936; l=8659;
 i=linux@how.dk; s=20261224; h=from:subject:message-id;
 bh=WKPdKaDWxzJkWr/1tDltpxXuJXDgfLJIUbUfUk1TPg0=;
 b=odKPQNg+/XCYyltmM0NrgQ9jk4eVCxyNHu5jkDzWauialPR6FUcAE9b6z7P7hFov7XbMkPth2
 pQNKFK6qp8XDCjjuCZXVa6kslpS9E+NmiO+DggZmzcQbbTfROOxg5tX
X-Developer-Key: i=linux@how.dk; a=ed25519;
 pk=cbkfs6tFdODedO7bUx/BY9J8nSjRKU9ajNzIcwblsC8=
X-Endpoint-Received: by B4 Relay for linux@how.dk/20261224 with
 auth_id=1987
X-Original-From: Peter Favrholdt <linux@how.dk>
Reply-To: linux@how.dk
Content-Transfer-Encoding: 7bit

From: Peter Favrholdt <linux@how.dk>

Add a multitouch selftest for the Elan/Wacom WACF2205 (04F3:3355)
ForcePad, whose 256-byte Win8 PTPHQA certification feature report
(Report ID 0x06) uses Digitizers page usage 0x000d00c5 instead of
vendor page 0xff0000c5.

Verify that hid-core classifies the device as HID_GROUP_MULTITOUCH_WIN_8
(modalias group g0004), that hid-multitouch enables confidence/palm
rejection (ABS_MT_TOOL_TYPE) and passes all Win8 confidence tests, and
that the integrated stylus collection (Report ID 0x12) is exported with
its expected pen, pressure, and tilt capabilities.

Signed-off-by: Peter Favrholdt <linux@how.dk>
---
 .../testing/selftests/hid/tests/test_multitouch.py | 33 ++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/tools/testing/selftests/hid/tests/test_multitouch.py b/tools/testing/selftests/hid/tests/test_multitouch.py
index 7897340118..490784de66 100644
--- a/tools/testing/selftests/hid/tests/test_multitouch.py
+++ b/tools/testing/selftests/hid/tests/test_multitouch.py
@@ -2290,3 +2290,36 @@ class Testsynaptics_06cb_ce26(TestWin8TSConfidence):
             input_info=(BusType.I2C, 0x06CB, 0xCE26),
             rdesc="05 01 09 02 a1 01 85 02 09 01 a1 00 05 09 19 01 29 02 15 00 25 01 75 01 95 02 81 02 95 06 81 01 05 01 09 30 09 31 15 81 25 7f 75 08 95 02 81 06 c0 c0 05 0d 09 05 a1 01 85 03 05 0d 09 22 a1 02 15 00 25 01 09 47 09 42 95 02 75 01 81 02 95 01 75 03 25 05 09 51 81 02 75 01 95 03 81 03 05 01 15 00 26 45 05 75 10 55 0e 65 11 09 30 35 00 46 64 04 95 01 81 02 46 a2 02 26 29 03 09 31 81 02 c0 05 0d 09 22 a1 02 15 00 25 01 09 47 09 42 95 02 75 01 81 02 95 01 75 03 25 05 09 51 81 02 75 01 95 03 81 03 05 01 15 00 26 45 05 75 10 55 0e 65 11 09 30 35 00 46 64 04 95 01 81 02 46 a2 02 26 29 03 09 31 81 02 c0 05 0d 09 22 a1 02 15 00 25 01 09 47 09 42 95 02 75 01 81 02 95 01 75 03 25 05 09 51 81 02 75 01 95 03 81 03 05 01 15 00 26 45 05 75 10 55 0e 65 11 09 30 35 00 46 64 04 95 01 81 02 46 a2 02 26 29 03 09 31 81 02 c0 05 0d 09 22 a1 02 15 00 25 01 09 47 09 42 95 02 75 01 81 02 95 01 75 03 25 05 09 51 81 02 75 01 95 03 81 03 05 01 15 00 26 45 05 75 10 55 0e 65 11 09 30 35 00 46 64 
 04 95 01 81 02 46 a2 02 26 29 03 09 31 81 02 c0 05 0d 09 22 a1 02 15 00 25 01 09 47 09 42 95 02 75 01 81 02 95 01 75 03 25 05 09 51 81 02 75 01 95 03 81 03 05 01 15 00 26 45 05 75 10 55 0e 65 11 09 30 35 00 46 64 04 95 01 81 02 46 a2 02 26 29 03 09 31 81 02 c0 05 0d 55 0c 66 01 10 47 ff ff 00 00 27 ff ff 00 00 75 10 95 01 09 56 81 02 09 54 25 7f 95 01 75 08 81 02 05 09 09 01 25 01 75 01 95 01 81 02 95 07 81 03 05 0d 85 08 09 55 09 59 75 04 95 02 25 0f b1 02 85 0d 09 60 75 01 95 01 15 00 25 01 b1 02 95 07 b1 03 85 07 06 00 ff 09 c5 15 00 26 ff 00 75 08 96 00 01 b1 02 c0 05 0d 09 0e a1 01 85 04 09 22 a1 02 09 52 15 00 25 0a 75 08 95 01 b1 02 c0 09 22 a1 00 85 06 09 57 09 58 75 01 95 02 25 01 b1 02 95 06 b1 03 c0 c0 06 00 ff 09 01 a1 01 85 09 09 02 15 00 26 ff 00 75 08 95 14 91 02 85 0a 09 03 15 00 26 ff 00 75 08 95 14 91 02 85 0b 09 04 15 00 26 ff 00 75 08 95 3d 81 02 85 0c 09 05 15 00 26 ff 00 75 08 95 3d 81 02 85 0f 09 06 15 00 26 ff 00 75 08 95 03 b1 02 85 0e 09 07 15 00 26 ff 00 7
 5 08 95 01 b1 02 c0",
         )
+
+
+class TestElan_04f3_3355(TestWin8TSConfidence):
+    def create_device(self):
+        return PTP(
+            "uhid test elan_04f3_3355",
+            max_contacts=5,
+            input_info=(BusType.I2C, 0x04F3, 0x3355),
+            rdesc="05 01 09 02 a1 01 85 01 09 01 a1 00 05 09 19 01 29 02 15 00 25 01 75 01 95 02 81 02 95 06 81 03 05 01 09 30 09 31 15 81 25 7f 75 08 95 02 81 06 75 08 95 05 81 03 c0 06 00 ff 09 01 85 0e 09 c5 15 00 26 ff 00 75 08 95 04 b1 02 c0 06 00 ff 09 01 a1 01 85 53 09 01 95 29 75 08 81 06 85 0d 09 c5 15 00 26 ff 00 75 08 95 04 b1 02 06 02 ff 06 02 ff 85 70 09 c8 15 00 26 ff 00 75 08 95 04 b1 02 85 71 09 c9 96 62 00 75 08 b1 02 85 72 09 ca 95 42 75 08 b1 02 85 63 09 cb 95 40 75 08 b1 02 06 00 ff 06 00 ff 85 0c 09 c6 96 62 00 75 08 b1 02 85 0b 09 c7 95 82 75 08 b1 02 c0 05 0d 09 05 a1 01 85 52 05 09 09 01 15 00 25 01 75 01 95 01 81 02 75 01 95 02 81 03 06 00 ff 09 c8 75 01 95 01 81 02 05 0d 09 54 25 0f 75 04 95 01 81 02 75 08 81 03 05 0d 09 56 15 00 25 64 55 0c 66 01 10 47 ff ff 00 00 27 ff ff 00 00 75 10 95 01 81 02 05 20 0a 94 04 27 00 08 00 00 55 01 66 01 01 47 00 08 00 00 75 10 95 01 81 02 55 00 65 00 45 00 05 0d 09 22 a1 02 09 47 09 42 15 00 25 01 75 01 95 02 81 02 75 01 
 95 02 81 03 09 51 25 05 75 04 95 01 81 02 05 01 09 30 15 00 26 11 12 35 00 46 6c 39 55 0d 65 11 75 10 95 01 81 02 09 31 26 49 0b 46 f0 23 46 f0 23 81 02 05 0d 27 00 08 00 00 55 01 66 01 01 66 01 01 47 00 08 00 00 75 10 95 01 09 30 81 02 55 00 65 00 45 00 c0 05 0d 09 22 a1 02 09 47 09 42 15 00 25 01 75 01 95 02 81 02 75 01 95 02 81 03 09 51 25 05 75 04 95 01 81 02 05 01 09 30 15 00 26 11 12 35 00 46 6c 39 55 0d 65 11 75 10 95 01 81 02 09 31 26 49 0b 46 f0 23 46 f0 23 81 02 05 0d 27 00 08 00 00 55 01 66 01 01 66 01 01 47 00 08 00 00 75 10 95 01 09 30 81 02 55 00 65 00 45 00 c0 05 0d 09 22 a1 02 09 47 09 42 15 00 25 01 75 01 95 02 81 02 75 01 95 02 81 03 09 51 25 05 75 04 95 01 81 02 05 01 09 30 15 00 26 11 12 35 00 46 6c 39 55 0d 65 11 75 10 95 01 81 02 09 31 26 49 0b 46 f0 23 46 f0 23 81 02 05 0d 27 00 08 00 00 55 01 66 01 01 66 01 01 47 00 08 00 00 75 10 95 01 09 30 81 02 55 00 65 00 45 00 c0 05 0d 09 22 a1 02 09 47 09 42 15 00 25 01 75 01 95 02 81 02 75 01 95 02 81 03 09 51 25 05 7
 5 04 95 01 81 02 05 01 09 30 15 00 26 11 12 35 00 46 6c 39 55 0d 65 11 75 10 95 01 81 02 09 31 26 49 0b 46 f0 23 46 f0 23 81 02 05 0d 27 00 08 00 00 55 01 66 01 01 66 01 01 47 00 08 00 00 75 10 95 01 09 30 81 02 55 00 65 00 45 00 c0 05 0d 09 22 a1 02 09 47 09 42 15 00 25 01 75 01 95 02 81 02 75 01 95 02 81 03 09 51 25 05 75 04 95 01 81 02 05 01 09 30 15 00 26 11 12 35 00 46 6c 39 55 0d 65 11 75 10 95 01 81 02 09 31 26 49 0b 46 f0 23 46 f0 23 81 02 05 0d 27 00 08 00 00 55 01 66 01 01 66 01 01 47 00 08 00 00 75 10 95 01 09 30 81 02 55 00 65 00 45 00 c0 06 00 ff 09 ca 75 08 95 00 81 03 05 0d 85 02 09 55 09 59 75 04 95 02 25 0f b1 02 85 07 09 60 75 01 95 01 15 00 25 01 b1 02 95 0f b1 03 05 0e 09 01 a1 02 09 23 85 09 15 00 25 64 35 00 45 00 55 00 65 00 75 08 95 02 b1 02 c0 09 01 a1 02 85 43 35 00 45 00 95 01 75 08 15 01 25 07 09 21 91 02 15 00 25 04 09 23 91 02 09 24 25 05 91 02 09 25 46 e8 03 66 01 d0 26 e8 03 26 e8 03 75 10 91 02 09 28 36 e8 03 46 88 13 16 e8 03 26 88 13 91 02 65 00 55
  00 35 00 45 00 85 42 75 10 95 05 05 0e 09 10 a1 02 05 0a 16 08 10 26 15 10 19 03 29 07 b1 02 c0 05 0e 09 11 a1 02 05 0a 15 00 27 ff ff 00 00 19 03 29 07 b1 02 c0 c0 05 0d 85 08 09 b0 35 78 46 8c 00 66 01 01 15 01 25 03 95 01 75 02 b1 02 75 0e b1 03 85 06 09 c5 15 00 26 ff 00 26 ff 00 75 08 96 00 01 b1 02 c0 05 0d 09 0e a1 01 85 03 09 22 a1 00 09 52 15 00 25 0a 75 10 95 01 b1 02 c0 09 22 a1 00 85 05 09 57 09 58 75 01 95 02 25 01 b1 02 95 0e b1 03 c0 c0 05 0d 09 01 a1 01 85 12 35 00 09 20 a1 00 09 42 09 44 09 45 09 3c 09 5a 09 32 15 00 25 01 75 01 95 06 81 02 06 00 ff 09 44 09 5a 95 02 81 02 05 01 09 30 26 8c 23 46 6c 39 65 11 55 0d 75 10 95 01 81 42 09 31 46 f0 23 26 58 16 81 02 45 00 65 00 55 00 05 0d 09 30 75 10 26 00 10 81 02 06 00 ff 09 5b 16 00 80 26 ff 7f 75 10 81 02 05 0d 09 5b 17 00 00 00 80 27 ff ff ff 7f 75 20 81 02 06 00 ff 09 00 75 08 26 ff 00 15 00 81 02 05 0d 09 3b 81 02 65 14 55 0e 16 d8 dc 26 28 23 36 d8 dc 46 28 23 75 10 09 3d 81 02 09 3e 81 02 c0 06 00 ff 09 c6 85 
 11 96 80 0d 75 08 b1 02 c0",
+        )
+
+    def test_win8_digitizer_cert_and_stylus(self):
+        """Verify 0x000d00c5 PTPHQA blob classifies the device as
+        HID_GROUP_MULTITOUCH_WIN_8 (MT_CLS_WIN_8), enabling confidence/palm
+        rejection and exporting the integrated stylus collection."""
+        uhdev = self.uhdev
+        evdev = uhdev.get_evdev()
+        assert evdev is not None
+        assert evdev.has(libevdev.EV_ABS.ABS_MT_TOOL_TYPE)
+
+        # HID_GROUP_MULTITOUCH_WIN_8 is group 0x0004 in modalias
+        modalias = (uhdev.input_nodes[0].sysfs.parents[2] / "modalias").read_text().strip()
+        assert "g0004" in modalias, f"Expected HID_GROUP_MULTITOUCH_WIN_8 (g0004), got {modalias}"
+
+        # Integrated stylus (Report ID 0x12, Application Digitizer / Physical Stylus)
+        pen = uhdev.get_evdev("Pen")
+        assert pen is not None
+        assert pen.has(libevdev.EV_KEY.BTN_TOOL_PEN)
+        assert pen.has(libevdev.EV_KEY.BTN_STYLUS)
+        assert pen.has(libevdev.EV_ABS.ABS_PRESSURE)
+        assert pen.has(libevdev.EV_ABS.ABS_TILT_X)
+        assert pen.has(libevdev.EV_ABS.ABS_TILT_Y)
+        assert pen.has_property(libevdev.INPUT_PROP_POINTER)

-- 
2.55.0


