Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796646904;
	b=ptaiQLKljkqCZ3DraULgSzbKh5n9mtKOXHvPmaArfxguV5eMmWynhnCUpieMUubArkVM
	 qR6REVJdu/yhsn6vdOMQ2oACyWTXTGP9YStUt820RjBkYohQ6DKmldEd3E/cVEPjkz7sp
	 6g8aI31+R5EQ4t2KQrlZnKgFo+24hKUGtetbapXxqv0Mwp53p/kVIqwagBvdW6+FqShHW
	 njblPJnb+Gj7rtOn5xRwxbtV8y1QH9DsHhe9X9kMtBVmNhROplUsw22i1uX9H5RQyY95E
	 9mgKCsz0J7EoGQjpeL/2u7oCpPL+D+fFs1rgleXA6p7RRFFKp2tQ3y32FAp+mXSPGFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646904;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=349uNc2Gje5AYMWtPHcOek3Z3gTwvUm3m74nB+KCe3Y=;
	b=moghUshuU8vyj+zB/zsezunWy8XzswLM0WCR4nmsvWc7el7VWS11ENQ1wm7cRwps6E+J
	 02b9SbVx26MjTjSpGxaHWoN1Z/PUb6soSx9SQZ3a/gizeuBMKsJtLWAIwoRews06AGLt4
	 jKUfhdzItAlw1uH0OeSCBTy93mqYkaDQKibsQ95CQsA9abwqbelu3s4txHNVfXLy9z46/
	 dlItdYUyvVkn7nkIpQBlokoclD1htbQ39E+w795VPT1kRwmPsXNXaNYMtdH600ugB4P7w
	 w33cJ1jr/raY7vchcps6MUs5EUp19ChGzwv6ho+2AHt0aThKtGhvlLZf8KNZuefevrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RAUP6Nh+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10587606A333;
	Mon,  7 Dec 2026 12:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RAUP6Nh+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796646903;
	b=UphGPtAAOd9Pc4uOHCLvf4Mve0B95kPWu8q5wLmrm5vm3/O08uvAX9dO+GQNK7Jxw25V
	 hhNyWUGveieShSmfo3IoHpLQRLxXHL7OGa6dmOMeiZUCQtTHGJhEKyB4VtvA8Swx0zGfb
	 CfUbhMBVtItBMyuYwqnzALKC/c+lomD4pjYWA6I2qQ+yUIpuRQnVbxUvxpeMFwwgXP8mr
	 V5TFM4lQFPMcY2hxv9GEZR0bIQzcadHBxQlITjCNL2xc8GEm/UqnIdYf8bsQbWW7DXaw5
	 1gfXCJZ2LVA2wvNDOtsCTe3ud+k4dZnPhR0Z4ekPugocEWJ/qDn2Q00jN7FoYWjl6EQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796646903;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=349uNc2Gje5AYMWtPHcOek3Z3gTwvUm3m74nB+KCe3Y=;
	b=3Z604lV3TG1rOM+5yF0OoC4Hc0dFQofcQq082r3IMrGDRY+mGlCh8OV0WOvnH0KZ86e2
	 jKsO36gfoVUB+eNe1umHl1fGw1CAvuyV0A4REISV+dI8XhYWSeHdOwWPMzrcbIDBgJmrg
	 Ph+vTm8b9rklo1GNzFiSrveKWQuYp81qmb9VLDUcUZGnbjJyjxO96XVksC2/b8jiNJGCs
	 Je+r4JTVgwYhPEUMnUiQbdrkCfLqnY+bidUAKUgGQXKDYt97WPXeB411HFFWOAQ5sx9t1
	 J7RIXOif/rW1FlZLkvWJjoLA/4nRnTN1FZ4Z15iP2K3K5YIJeIe3RMDEwhTeUTV03kw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B5DA71F0093B;
	Mon,  7 Dec 2026 12:35:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646903;
	bh=349uNc2Gje5AYMWtPHcOek3Z3gTwvUm3m74nB+KCe3Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RAUP6Nh+bXkN0dM4k/cmUNaWqAGLeu+yBd2SmGRYmRrtlr/KjcdWBaGOYv9WyRq0j
	 R7HXLiPbP1rXJMcQuy0A5ebOZCilTkCyfPpObx+HxUwaskGDj7eydpGc58RescM4XQ
	 GEkUXpMrKV6s4HdCpxaIj6X8kdCC5cTpAAVRGt8hWjGcxYJMZMG2hZtHvcCgwJ8z6l
	 lVk33jnqv6C+Aovri4s2zBKfcX0AXEGBHGFPYxHvXSKGftw/ZlbV96k7hFlUyZXakP
	 V4XdbYMj9B1bv0R3AizBVky4nPYUKLn4BAzgE86+ZbBrCxM1yRtXqxxgHkWai14gpa
	 SLUkjKtTKglLg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 42A9250CC3;
	Mon,  7 Dec 2026 12:35:00 +0000 (UTC)
From: Michael Reeves via B4 Relay <devnull+michael.reeves077.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 12:34:58 +0000
Subject: [PATCH v6 2/8] dt-bindings: input: Add common HID properties
 schema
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
Message-Id: <20261207-b4-apple-mtp-keyboard-v6-2-5981a5a9700d@gmail.com>
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
In-Reply-To: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
To: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
 Neal Gompa <neal@gompa.dev>, Jassi Brar <jassisinghbrar@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
 Benjamin Tissoires <bentiss@kernel.org>, 
 Michael Reeves <michael.reeves077@gmail.com>
Cc: asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-input@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796646898; l=1236;
 i=michael.reeves077@gmail.com; s=20261107; h=from:subject:message-id;
 bh=t7EN1ZkYNdmIydhLSTbmDbmk4Hyh/Oh8fykuEQ0DL4U=;
 b=SnRyuTB3t6zBmJr/F/OkKdncQDfJTZAsnKPe6LXHOkD4RpjmTUSiHi3P6JKcmg1/zi3wPFUeB
 9rBeuCZ/ApuBA0PpnDm4CQQrxj+ffnj/hqa9+4w9OQkazIflDajNCLk
X-Developer-Key: i=michael.reeves077@gmail.com; a=ed25519;
 pk=ykwkLcuByJYb/cdLc2UuoYP03pIzwrscEZg30+4tJL8=
X-Endpoint-Received: by B4 Relay for michael.reeves077@gmail.com/20261107
 with auth_id=1442
X-Original-From: Michael Reeves <michael.reeves077@gmail.com>
Reply-To: michael.reeves077@gmail.com
Content-Transfer-Encoding: 7bit

From: Michael Reeves <michael.reeves077@gmail.com>

Add a shared schema for generic HID device properties, defining
hid-country-code to represent the USB HID bCountryCode value for
localized keyboard layouts.

Signed-off-by: Michael Reeves <michael.reeves077@gmail.com>
---
 Documentation/devicetree/bindings/input/hid.yaml | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/Documentation/devicetree/bindings/input/hid.yaml b/Documentation/devicetree/bindings/input/hid.yaml
new file mode 100644
index 000000000000..38a59e99e3cc
--- /dev/null
+++ b/Documentation/devicetree/bindings/input/hid.yaml
@@ -0,0 +1,21 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/input/hid.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: HID Devices Common Properties
+
+maintainers:
+  - Michael Reeves <michael.reeves077@gmail.com>
+
+properties:
+  hid-country-code:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    default: 0
+    maximum: 255
+    description:
+      USB HID country code (bCountryCode) for the keyboard layout variant.
+      The default value of 0 indicates a non-localized layout.
+
+additionalProperties: true

-- 
2.56.0


