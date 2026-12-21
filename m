Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797835138;
	b=Xvt+fZkYiIhik6rX3SN0uOdkI42WRv5WTdgZiBucfLOneNJAiGElsA79nma4Upql4ATF
	 QBWwYF1D+8//+TbbUcBo9FHh7bi7QRMIaoAoiWFsimxyrmfJzQpInUsXv150hJum9+KJc
	 Nk4qYlfiVcVgYjvdW2dwo6O7od+ttubK0dQThkHJzAD4btwaQpmYvMv8ew99rmO/S8YgD
	 hvXdPIhIlW0ABRGamB9wLuy05jE8LprsWL7gKo7Qpz7pEC9CmGb59o+TeqaIaenIaRb8a
	 SJXQBBOLgGDSIlwhddLWbTEXi6nu8uE+N8XEOdDYkT5ttRuReQBL+LKdWCSo6JP1+Fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835138;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=2QgNuJu1sdd2GJ1a9ceEFRG+QPXZmHl6KE1XpYikdAs=;
	b=rU9N93QmOlwQ96N8upcJZi0i7YO+ZFk5XR59n0rXRZvv9inX8vh29spo17khLA6dcLv0
	 EG+xxxGuzKviJTQ3yBvYjHgXsVPXMVLWf0SOzm/omSz9gpjNAhcMsQ/j7Vdv3NQvWsKlP
	 MAV27Cg2x6OJe0VW4jucR3XBxYD3Em7YhhjVEA2cZjZU/TOIzcvLuj6PdxQmUYcGCFxiw
	 lXfNcl0ah8QoOSML0G6IFkfJvWZWN/rPANddsgn3xvMO/SkUGgMcYeLjgS+BYCZob/sSy
	 YJOQ3MgzpRwib2+Ry212NAXf7DuAF6pf+hh9RBS7OjFqFHHANK3ErOF4x1n46V86XCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=jkeZeBKm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1495B606A333;
	Mon, 21 Dec 2026 06:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=jkeZeBKm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797835137;
	b=kgEXxkTuFDwnnEL/vrwrM7v5vzK1+0//w8HHCREHKCRAtWyA559FocT7n/Z5gFW3HvBp
	 j3hxB47LaAitNomSJZU5dY6R7yyOqXokG+toDolMNMFbeqvvQYlMTMKZAWXCT3EyLgt4z
	 ymHpc092gnHA4DhKbE0TQIUkqJIonmucckkJAicl57TaUWA7ppg+VVzYSIUp854VTE824
	 pyDMP0yorCaJYE+tlmqusfer5OWZkWC2atG51UPzyYHD+cEQTELluguRXDGaLbx9fYghD
	 t6X0ejzpvmoRzXB7SSI4Y5bVdykg85nwrYdMLKJAx8DS1mzrrXZNRb7RJZtxO3PjdGg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797835137;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received;
	bh=2QgNuJu1sdd2GJ1a9ceEFRG+QPXZmHl6KE1XpYikdAs=;
	b=vG3SPyzbCaf1Am418KnMoHSqj9CwiTsX2Q0qXHH/YiybULl2mvMKDD4Zxeepl2lFSaB+
	 LgQKmRMNsn4NNcGWmcQg0uYmJpnt9WSHD+y5SOVz5Nm92cB3ENE/M1V24TrdiFgSwbIXI
	 PxA63YekPdBomj8wyANLCdo1RoAA1MCl0lfe4qzfddezpvpk0z66LiPi1nFsklYp/cVdJ
	 2VqsO+wvQGsA6nXfoxoPZ2xESosJVTtD2Vf4ECvJ+1/NSdccnwb75XhC8BVemZIk3JfzW
	 mBD0lN89OrrTpGQB4u4ea4KDiLdFC2ifR6PZj5FYDUmeqPtsZcV1wr/mTzOubn55WHg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EAE461F000DA;
	Mon, 21 Dec 2026 06:38:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1797835137; bh=2QgNuJu1sdd2GJ1a9ceEFRG+QPXZmHl6KE1XpYikdAs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jkeZeBKmpoqv+eqEL8EZNHCVM3HkqXvKihDJw0H9JLgEp1YfrPM+O9LgysDVgDE4L
	 CmkWrLyp+6SMueOGKq0wNu7V9VH6mxq8E+MNMnegqgc+fJj8Qxao3YmrZqk9Xeq0hn
	 aKaUjxg7jD1uu3AaMn7jI/ZnO1uCgPXwoa+PeiTQ=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7DC5155F21;
	Mon, 21 Dec 2026 06:38:56 +0000 (UTC)
From: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
Date: Mon, 21 Dec 2026 14:38:45 +0800
Subject: [PATCH v2 1/2] Input: introduce MSC_UNICODE character key events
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
Message-Id: <20261221-input-v2-1-bf0391d6103d@linux.dev>
References: <20261221-input-v2-0-bf0391d6103d@linux.dev>
In-Reply-To: <20261221-input-v2-0-bf0391d6103d@linux.dev>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Dexuan Cui <decui@microsoft.com>, 
 Harry Cutts <hcutts@chromium.org>, 
 Peter Hutterer <peter.hutterer@who-t.net>, 
 Qingyan Li <soragoto@soragoto.io>, linux-input@vger.kernel.org, 
 linux-doc@vger.kernel.org, zhanjun@uniontech.com, kernel@uniontech.com, 
 Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797835132; l=4046;
 i=cryolitia.pukngae@linux.dev; s=20260401; h=from:subject:message-id;
 bh=piLJtF7fhl0dT/Io9okftIi4xvxTT59diPR4GKpKmzI=;
 b=GVvX5bOfrcaAM5I/q4vc5/TjkdS3I8mBnLr6k4bwo2S8eV2Wc8l7UuFAT6KcFlPXtbNIcnMnG
 bqYvVDk+rzCDhiuYhIwbsM+QrRfjtyE0UR2THsRaOTDJezgR1BdTwhG
X-Developer-Key: i=cryolitia.pukngae@linux.dev; a=ed25519;
 pk=kF6wBkp7j9167keuk8Q9RvPgMRPuHlJztbLy0vbJ3K0=
X-Endpoint-Received: by B4 Relay for cryolitia.pukngae@linux.dev/20260401
 with auth_id=712

A programmable keyboard may have a key that directly reports a Unicode
character rather than a layout-dependent keycode. A device supplying
already resolved text can also represent a character as a press and
release pair.

Introduce MSC_UNICODE with the Unicode scalar value and key state
encoded in the event value. Keep the state transitions so userspace
can handle modifiers and autorepeat. The input core validates the
scalar but does not maintain a Unicode key state bitmap or generate
repeat events.

Document the encoding and how consumers should handle an interrupted
event stream. Deliver the events only to input handlers.

Suggested-by: Qingyan Li <soragoto@soragoto.io>
Signed-off-by: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
---
 Documentation/input/event-codes.rst    | 25 +++++++++++++++++++++++++
 drivers/input/input.c                  | 12 +++++++++++-
 include/uapi/linux/input-event-codes.h |  1 +
 3 files changed, 37 insertions(+), 1 deletion(-)

diff --git a/Documentation/input/event-codes.rst b/Documentation/input/event-codes.rst
index 77a6c9b3956d..d1b793d64124 100644
--- a/Documentation/input/event-codes.rst
+++ b/Documentation/input/event-codes.rst
@@ -299,6 +299,31 @@ A few EV_MSC codes have special meaning:
     unknown.  If the device does not provide this information, the driver must
     not provide it to user space.
 
+* MSC_UNICODE:
+
+  - Reports a Unicode key press or release. The event value is encoded
+    as ``(codepoint << 1) | pressed``, where pressed is 1 for a press and 0
+    for a release. The codepoint is a Unicode scalar value in the range
+    U+0000 to U+10FFFF excluding U+D800 to U+DFFF (surrogate code points).
+    Negative event values and values encoding invalid scalars are
+    discarded by the input core. NUL, control characters, unassigned
+    code points and noncharacters are not reserved by this interface.
+  - Devices providing resolved text without key state can report each
+    character as a press followed by a release. The codepoint does not
+    require mapping through a keyboard layout. Consumers can handle
+    held Unicode keys, autorepeat and other keys or modifiers as
+    appropriate.
+  - The input core does not track Unicode key state, suppress duplicate
+    events or generate autorepeat. Unicode key state cannot be queried
+    with EVIOCGKEY. Consumers should start with no held Unicode keys,
+    discard their held Unicode state on SYN_DROPPED or other known
+    loss of the event stream, and tolerate releases without a preceding
+    press. Events are delivered only to input handlers, not to the
+    device's event callback.
+  - A device advertises this capability using the MSC_UNICODE bit in
+    its EV_MSC capabilities. SYN_REPORT delimits input event packets as
+    usual; it does not provide atomic submission of a string.
+
 EV_LED
 ------
 
diff --git a/drivers/input/input.c b/drivers/input/input.c
index 4e732519d057..f59d3058f39b 100644
--- a/drivers/input/input.c
+++ b/drivers/input/input.c
@@ -271,8 +271,18 @@ static int input_get_disposition(struct input_dev *dev,
 		break;
 
 	case EV_MSC:
-		if (is_event_supported(code, dev->mscbit, MSC_MAX))
+		if (!is_event_supported(code, dev->mscbit, MSC_MAX))
+			break;
+
+		if (code == MSC_UNICODE) {
+			unsigned int codepoint = (unsigned int)value >> 1;
+
+			if (codepoint <= 0x10ffff &&
+			    (codepoint < 0xd800 || codepoint > 0xdfff))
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


