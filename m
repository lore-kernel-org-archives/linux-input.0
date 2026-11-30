Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795997649;
	b=H/bpZh1gSwToWpUOKYqqaGQ7Guq1g337QLeS7/7SwcJbwxTfoWQ5Il2GrPlTond268zq
	 4WsKYiBKiKOhu2fBQP59ALH7pmqkSIoaTbhr2iN6LOZdnevE7GNA7jlbleq2/TOkG+FjO
	 yYV0GcBoYlcCQya4PyCgyjSzULRbrDGSQ72QrMsewS8ywvD+EGste3DkZa2o5Qv1S9Tay
	 Yn6u8G+MoltXLnejptIMiCV/tUN3NR4mTdpFJQEzM3Xrw7zST2bo6ssl17AXGWVwg02cj
	 1wrs1j9A0qfzftdWTaNEY4P+IZGut+TTIp+bf3qqyZNs9cy9GknHB2qb12hJ5vo/kIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997649;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=s+9Na8WDLoIQ4RZjOx1L6fmbvtPYZC1NN4QuH1QUgLo=;
	b=1YfkvBU2ApM50CmzfRtWEMxeJT9UX79wGz61RYyLERoiUYnahKvQU/hEIahTpSZeTyxr
	 JQiqbomyh9iqxQtoftpNP/AgVseI4rtvnqANDXNk/3EPo6VBHo3oxmlTyT6wvD486WPMJ
	 FLm1UwpUjo4iv9LuEh5+ac0kCC4aQQkPs6IZweFK8Lihc1UlO6O5Vczud1MzMaHnoUy2B
	 DzLwioErBIjUytPpiEj9r7FY3r6dSO/hoMkTf2mpI+uoIjlfRaLKJOer+JnZzDQlI4kEU
	 H1DW8OdZxr9hKLGMXgKlryySd96v3pK6NHVW7Vcvh7kD3iVl9Qkmw3MuztaQfdLtvWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjc7IDWl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A9F606A327;
	Mon, 30 Nov 2026 00:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjc7IDWl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795997649;
	b=IpkpsM2ZYpkGDMHMsM8sZA48nNhS/UBES4ZUin8kJBff3/RndiqQkieL76/UWQonaZ8n
	 weOepBGFiFoT3XjhXVQJocy6F0Q9PFMCJJ757xr4Id+io3mDwIwdhTwUO0Kgb1luxt+In
	 pWaj4a3E44/E6hzJ3khiIMxXs1qGZnhkjHrIjYOtNVpraYWEkC1OsuxvHQktyyUdWbhuw
	 BQQ9XaWtXn409HkKfI5YDd+KcjbLAIZ06qe7lCD41r3/dCY4CrlL3jTlU/xfWj+UvIyFT
	 YJnj3/wXJEnS9uFIntBjYreZULvnuYN+JITqsD0AjSEzwg1lF97Zm0nAh0FTsbyPnng==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795997649;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=s+9Na8WDLoIQ4RZjOx1L6fmbvtPYZC1NN4QuH1QUgLo=;
	b=Q7bkMqh2UMIirPbPPo3EjPGqoV3NI9NM7Xn4YFgcHVP25JJ2E5/yMhGE0bCnUUWA0Ivf
	 ISE5AD/NOaS2lsQVjIvRKVTqquFdnUlyZC9BVV9Siypjgy/VTYNumjrQAroSNx6LjD23V
	 ScGyXnSPSxjChpRP91iK5GiYj+rP9zPBWSKZfATPoCVcuuRlOYOcwYklWf1BAvD/5Oji2
	 KyN6CDnweNOrgXUdoW3cP5njE11gnqGARZnDefktd+XmlkjeDguR3/DkS6Ne6KmSvEn4L
	 8pXPutccdk5mnrrXhUlIH/0dXlqSaumsIkvhDUWHtLaGJEkeeMFm5KC4jgQaiXw+kqA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 139E51F00919;
	Mon, 30 Nov 2026 00:14:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997649;
	bh=s+9Na8WDLoIQ4RZjOx1L6fmbvtPYZC1NN4QuH1QUgLo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hjc7IDWl99b8jOb1G2tYNzGDad2p2dMX5grhlq4F2Z/9SLF8S6rVMWc5SehWEiYl+
	 vVXm72INC+/H0QOJ7e48QBFBxK22rWXUa6T7o7PCudm7M/RcKIvTEOXhCeqNrRk6Y6
	 vv10QrUkpMsPqdR1lCT9Rd97YT+bqheumTTjfcPoN4ilF/BiQTWJkja34tsyJqesFh
	 Bdk+fCROnqxHeph8RQnpc9JnqvIuHiwRbY2bRTK5cBgu7YRblvV0YU2WLpzQi+kDyb
	 qFMBsijwmNSmHaXlpR3dvK1uBzXwXR2xLBWGbR9J5TRdk8ZgK5aUIQDqn+rr9twfTL
	 nU8hADlvmdU2w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 971864E5FA;
	Mon, 30 Nov 2026 00:13:59 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Mon, 30 Nov 2026 01:13:49 +0100
Subject: [PATCH v8 2/9] dt-bindings: mfd: qcom,spmi-pmic: Allow the PMI8998
 haptics child node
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
Message-Id: <20261130-qcom-pmi8998-haptics-v8-2-a64ecd72d3bb@ixit.cz>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz>
In-Reply-To: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 David Heidelberg <david@ixit.cz>
Cc: David Collins <david.collins@oss.qualcomm.com>, 
 Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>, 
 Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>, 
 Fenglin Wu <fenglin.wu@oss.qualcomm.com>, 
 Casey Connolly <casey@connolly.tech>, linux-arm-msm@vger.kernel.org, 
 linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
 phone-devel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1348; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=iHpDHn7lPwampnx4gsZVhykCCDefIKrxqc/WqJwAP6M=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrDL/FvbfO41rH/dmsLzX933Ky3OwFqi5haTOJB
 5unpaphvg+JAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCawy/xQAKCRBgAj/E00kg
 cpTiD/0dr2YKcrfXioP8i8ozojsQcDJjRxW0LBNzFMaMdR/8crg7B14AZjybyoBisFs3ZsfHo7m
 8jujIJOccVNqg/VK/3yw7qkcl6/9XggjVSE3JE2GJ6d4l/0N3SaV2rMAc28QyQ9i95Ktnu//USP
 EhOAAtA4h0aPdacphte+p6hLs3WVoVrY6jg+pxxFqwaubPL6kVsFC9H1EP98PEDuGFEg+vgrorM
 XlWKGj47H1HT3GrPoaV7bzdrhQN1GZzjnEl0N5aUBC8lzdaHyQLZlrxS39MNUvFSR6x0EbP/3O/
 zwZMISma+ZWl0H8J1/vyw7izQ2VWlc3Bgw5RfD3G/d7lGCZGX3Eus/CgqajymjoLlQIfzhqt3s9
 lba7q/uZDuMDFsWVkNNFqLnbQuO0QmSJU7StOg8bY4950t3YXxfUxpq/J3g05GvmT8vPdC22mAk
 O6bt3rUErBqL5V0jaIpTGdeuh97VyUnto5z3Y+zOZK9rDiTGDeX7mG68RgB3FxFFQOvCN6GlHYX
 uZSi+lhW0zrCfQlf36GSpenv7xHD1wS0QWHtF5yGbemOmHuhoc+12tUWZSAgLY+RuvKY7YBRdxC
 TRXvczUt+x6ofib+aaZIjJaAgIOnRlaIZN1xrLE80dQUjcej9GqzdkqVVZV7mNR83f9mW4zQ1/N
 OCVTTKIEvkKjrsQ==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

The haptics child node currently validates only against the
qcom,spmi-haptics schema. Let it also match qcom,pmi8998-haptics.yaml,
which describes the older haptics module in PMI8998 with a different
register layout.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
 Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
index 7a889d8883835..3ed0e69e43ad2 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
@@ -166,17 +166,19 @@ patternProperties:
       - $ref: /schemas/power/supply/qcom,pmi8998-charger.yaml#
 
   "gpio@[0-9a-f]+$":
     type: object
     $ref: /schemas/pinctrl/qcom,pmic-gpio.yaml#
 
   "^haptics@[0-9a-f]+$":
     type: object
-    $ref: /schemas/input/qcom,spmi-haptics.yaml#
+    oneOf:
+      - $ref: /schemas/input/qcom,pmi8998-haptics.yaml#
+      - $ref: /schemas/input/qcom,spmi-haptics.yaml#
 
   "^led-controller@[0-9a-f]+$":
     type: object
     $ref: /schemas/leds/qcom,spmi-flash-led.yaml#
 
   "^nvram@[0-9a-f]+$":
     type: object
     $ref: /schemas/nvmem/qcom,spmi-sdam.yaml#

-- 
2.55.0


