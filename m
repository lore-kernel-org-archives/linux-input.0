Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796965290;
	b=mUVVRKaCfagZT7b7sPZxtx9q/sr4Q8Ai6XDkrVPn5ToARzMtrn9p2NXUk7hBsZDciSsH
	 D4D4SPGEaR2ddI/W6voE77kUFEuQkpBaBEm85F7C0M8GD5UdCng+BdKTr5zkUGr/1Rcqi
	 2UVfKV138CdjxQEU4Kvl4GDvaAxzjAAt2U7NoWgFfMha9+FBFA7V/z84hBKOjjpySTvs+
	 zsMRdotYx0QRdmoRPfNSMFJrICgtH/Su8xQw7jWVUSptJ+qtyJc+irNM4Y0ACKBk75TiS
	 wbxAW3oBeeZ6rM1IDiRQptC+NN5tM13odGqvzDb3C0qbpG0uU8hyX83rKzVL0hCBZlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965290;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=7z1ZCB0IrP7ERPQ2LWqkwFsmbHKTFMWw1jjsi9/o9xo=;
	b=W1KoxPGeIL5KzugZWGfLe4Le4CCUfeORbUoR1gDpU1lGbyrNXenHP0Qi8el7Vel4I+YV
	 v1B3nrKdxJvpqzc2klaCOjUiG5uGijxoJiuptKch+svkY96CAsg2ZHyIMYxBpsUagUxNI
	 nkiBJRkQfnMMVFCUdUrEJzMvUYWB3uCgAJMbET9UGkDxGicn3zBIUbBjx1H/5BntKb2Vp
	 lxbojvtl71xFBdjF2yEMc6kM9a+F3kJ0TGHFJwNFUse9sDT6xaRx7qPkDvwlS9EIzzphI
	 xwCoHykstd0USKikSgwzjpWgAaMJxx/lGYloJ2xREVI0GfRMTQFw6IzgJ3Kk0JkMj4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=KRvPErie;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57FB4606A31D;
	Fri, 11 Dec 2026 05:01:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=KRvPErie
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796965290;
	b=TEBXbOYDjQSCB/m/kUBBpclA1WmbBwKkKdGLWOdoVONBDEnPsh5PS7Ph+OhmYDht0oft
	 kg45oxxZqoxQ8R6iMH7uP/2pgUdTPP4kjnioZ2A5Wg4Jt2TZAhPCH67jTJY2NiTl05u10
	 TSkV4YyM+wY+rkM1kExKDio+g6oY4gziuJBDFLJ3YAkb/rKP0LKdhm/3B+gltMynlJc1M
	 koF00OO/WAGK0XJ3Op2tOIplqM2gH035cNoPx+myRwaZciR1ms7Szh8DRBvjEKYaC5wet
	 sFbvW2xzl1cf0PZ5wZ4rvbnEjEVFx2nrzEmtZ2P8l2n/LK4WWx8ZORXACD2EmfLERPw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796965290;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received;
	bh=7z1ZCB0IrP7ERPQ2LWqkwFsmbHKTFMWw1jjsi9/o9xo=;
	b=SVb0/GOMS7+bunrfnggLS9wZ8HdSSfh6pXOuh88123ZJbicEo++Ec+AFbodpIuuFhXZH
	 agCPTbFcjiUBXzVEQYpVbEX1Nae8IwqZILEwL6fet6enWuwWN/5oBaP96ogql4mRQ88+u
	 lEZ4iCk8TfWj2OP/kX2XUS01Y7E3T7ogR619UEzisuNZmsWKTML2NPs6nk5/T+N4tpW1X
	 WO3L+0eVqxM00vxhEFgrku2nKnfENX6cxmPIzj8SR5sNRL9LWtjIWksi2KWWQ/+tMgxsJ
	 1Ofy36lKFXa97ZRRUfIT4ro6oLlP6j22sH4W5S4H00o9ktAo8senQ8jxBBmlIXIIirw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2B8B51F00A06;
	Fri, 11 Dec 2026 05:01:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1796965290; bh=7z1ZCB0IrP7ERPQ2LWqkwFsmbHKTFMWw1jjsi9/o9xo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=KRvPErie1gSZN4947GsQc91hlmk4e/eM/rJHFPjExinI0EDPtBzEv0uwju6bz6pE1
	 fVKd45ZkL34u+fxU37FV43DdA4IXc63vS5/F4Zkkc0M3G92ITUp6EyXlnENQ1UBXzy
	 Ky37cByzEMhgYREW+iqdpEXCDxTBFzZE2LDOPU4I=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A8A6F52504;
	Fri, 11 Dec 2026 05:01:28 +0000 (UTC)
From: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
Date: Fri, 11 Dec 2026 13:01:26 +0800
Subject: [PATCH RFC 1/2] Input: introduce MSC_UNICODE character events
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-input-v1-1-f241b15db982@linux.dev>
References: <20261211-input-v1-0-f241b15db982@linux.dev>
In-Reply-To: <20261211-input-v1-0-f241b15db982@linux.dev>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Dexuan Cui <decui@microsoft.com>, 
 Harry Cutts <hcutts@chromium.org>, 
 Peter Hutterer <peter.hutterer@who-t.net>, linux-input@vger.kernel.org, 
 linux-doc@vger.kernel.org, zhanjun@uniontech.com, kernel@uniontech.com, 
 Qingyan Li <soragoto@soragoto.io>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796965287; l=3285;
 i=cryolitia.pukngae@linux.dev; s=20260401; h=from:subject:message-id;
 bh=3ztd0gN49FVK1uU0w4koyfhTceAUuBpR2EePvD09z28=;
 b=cr2oxZm8Ftg78/eWurY3oWWBAEIyTefAlj7qQ2r+FYTqZt4+BO73mRIvQXzxG7TS9Q56Qes+F
 KdmGQaatYBhDattKE2Zrem7Lltz+tM7hfUOClBj2oe19BGa0TgNggJQ
X-Developer-Key: i=cryolitia.pukngae@linux.dev; a=ed25519;
 pk=kF6wBkp7j9167keuk8Q9RvPgMRPuHlJztbLy0vbJ3K0=
X-Endpoint-Received: by B4 Relay for cryolitia.pukngae@linux.dev/20260401
 with auth_id=712

A programmable input device can already have a resolved character,
rather than a physical key. Translating it to a keycode would depend
on the receiving system's keymap and modifier state.

Introduce an input-only EV_MSC event carrying a Unicode scalar value.
Validate the range in the input core, drop invalid values, preserve
duplicate events and bypass the device's output event callback.

Document the event semantics, including the distinction between the
input event packet boundary and string submission.

Suggested-by: Qingyan Li <soragoto@soragoto.io>
---
 Documentation/input/event-codes.rst    | 17 +++++++++++++++++
 drivers/input/input.c                  | 10 +++++++++-
 include/uapi/linux/input-event-codes.h |  1 +
 3 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/Documentation/input/event-codes.rst b/Documentation/input/event-codes.rst
index 77a6c9b3956d..31ede44acc0c 100644
--- a/Documentation/input/event-codes.rst
+++ b/Documentation/input/event-codes.rst
@@ -299,6 +299,23 @@ A few EV_MSC codes have special meaning:
     unknown.  If the device does not provide this information, the driver must
     not provide it to user space.
 
+* MSC_UNICODE:
+
+  - Reports the submission of one Unicode scalar value, in the range
+    U+0000 to U+10FFFF excluding U+D800 to U+DFFF (surrogate code points).
+    Negative and out-of-range values and surrogate code points are
+    discarded by the input core. NUL, control characters, unassigned
+    code points and noncharacters are not reserved by this interface.
+    The value is not an encoded UTF-8 byte, UTF-16 code unit or keycode.
+  - Each event represents a separate submission, even if the same value
+    is reported consecutively. There is no release or autorepeat state.
+    Consumers interpret the value without applying a keyboard layout or
+    modifier state. The events are delivered only to input handlers,
+    not to the device's event callback.
+  - A device advertises this capability using the MSC_UNICODE bit in
+    its EV_MSC capabilities. SYN_REPORT delimits input event packets as
+    usual; it does not provide atomic submission of a string.
+
 EV_LED
 ------
 
diff --git a/drivers/input/input.c b/drivers/input/input.c
index 4e732519d057..fe88c43c1f7c 100644
--- a/drivers/input/input.c
+++ b/drivers/input/input.c
@@ -271,8 +271,16 @@ static int input_get_disposition(struct input_dev *dev,
 		break;
 
 	case EV_MSC:
-		if (is_event_supported(code, dev->mscbit, MSC_MAX))
+		if (!is_event_supported(code, dev->mscbit, MSC_MAX))
+			break;
+
+		if (code == MSC_UNICODE) {
+			if (value >= 0 && value <= 0x10ffff &&
+			    (value < 0xd800 || value > 0xdfff))
+				disposition = INPUT_PASS_TO_HANDLERS;
+		} else {
 			disposition = INPUT_PASS_TO_ALL;
+		}
 
 		break;
 
diff --git a/include/uapi/linux/input-event-codes.h b/include/uapi/linux/input-event-codes.h
index 4217950e5d16..9e090ee5f638 100644
--- a/include/uapi/linux/input-event-codes.h
+++ b/include/uapi/linux/input-event-codes.h
@@ -965,6 +965,7 @@
 #define MSC_RAW			0x03
 #define MSC_SCAN		0x04
 #define MSC_TIMESTAMP		0x05
+#define MSC_UNICODE		0x06
 #define MSC_MAX			0x07
 #define MSC_CNT			(MSC_MAX+1)
 

-- 
2.56.1


