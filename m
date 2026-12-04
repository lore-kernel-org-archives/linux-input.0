Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796422402;
	b=KBemTbvkRMurVOnz8diJgSjAyp59vglwRjK9RTHZIgmmbY1nrUizyw/Pcaj1+unwW9Kk
	 z1NkS7yATIetzGf6ccBtDNqTf1+9hwmNiMUvv2biK7sCj/VCFeigJWMRyZa3qya7wwNws
	 uufoq/oTGbkTdjMrBinTQnRoGXIouuY9Pe9bvjHvF67EQCZk3iMT3+XKen+jUPH3+Dbss
	 lvm4YDm7xWthuWhGAc87ildWsuZY0KQagmvPJNw36hq1u5SdG5I8pQ9MM6PC5WebCxAgK
	 UoL2dZh7ezdarPH2KcNTTufOZw6YY398v84qFCAeAhekcV+DtSZ9KrGFAlrDqBC+ZQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422402;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HZBbX2Cwa4K8Pr1bOdmp510vF7QhZueov04u/1/lKSg=;
	b=LDEf5pMARRdP6v/wfHSjxSoKict8MPnRheOsW4XQOCTmRVv7vgwQ4Oyx4jkAOJEyjbZJ
	 trKQA8kSR55z75d1e8b/B6+c0dcd5kX6UBUVnXXLhNKJQwM9O2sb6Ec7RSeBomPv3ZdEd
	 JE/abZ1YlWL2WFwof7hCOfug5NSjbKYt9ZECPDjgCekMclE2foJqrMP/qrTfOajM/nsMf
	 GPwayQRwldEFatk0ITLd4/DDOgZ4hgG42Q8iOrBuiWi3KLiTSMkP1gz99EwUHSLbcFnvh
	 MiDh+V/LR1P+G0Qh9qHRjwRYpqiL8P1SYQo4VK5HKftS8df83awW6O9CUIyyL8mtlnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="faWS7/Fm";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D561F606A32C;
	Fri,  4 Dec 2026 22:13:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=faWS7/Fm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796422402;
	b=IFvDAZ1SWNqjTQnKyXANH6U/EOEcMCrS2SXzlJZz6JWdROgLKKFxSq/JmYR1X7yRAcZZ
	 Ws62+3AyIeHZzm5jsBIcaRmPoPED782fPp93ldP3sWkv4TY5DgCUnWc8ReJQQdGFAYdbP
	 0W+6D9vphjQihlKpEQZsL32WV2oAUZX38zchQ34+kA6z5OVQnzgSVdevjjP9VX8untfjP
	 TRd6fLnKDqq7HQ7QqYD3ae3MCaZwtoVc9sxW81nBRrFWlj57K6+3+HHU4yAUivNfl7AjP
	 OTmEZN6RhDSzIQD6uveIEJtOqB3O5ixDTV97GZJGMbf9xO2lX4RFvD8xLNnR3o5Aj9A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796422402;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HZBbX2Cwa4K8Pr1bOdmp510vF7QhZueov04u/1/lKSg=;
	b=iTgmr9NCToEAGNXpw1vClSDlII0ErzUEVH2lvFTrZYoPphVflxgx5RrxgkoavA3PlECH
	 67E1yl13rA7X+fZnuDrQ2b4G6hVDYvn8V0rAAycACb+iogPXdV8pzXK5JeOsmSxsoLJjC
	 j274i0Bvtvwph84JFk5REqOMZlrK4Ix4jvrQXE7g74NkRb4MjNS9PRnjNAXB7q0TJ5It9
	 IrdzcdGazUF4FO/K6d7Scm0mi+d9/eN5NfwFC0jNo54OeJ1IOE/DAjXr3s6RpkP63X61s
	 YJpm387s8yeA+bp/ON8TvaCYTTAfnlahzloHQs+xKU/IFrxEaIEVJc/U79E9ji+Lw2w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DCA5B1F00A06;
	Fri,  4 Dec 2026 22:13:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796422402;
	bh=HZBbX2Cwa4K8Pr1bOdmp510vF7QhZueov04u/1/lKSg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=faWS7/FmFtko8zbJpkw/xNUSLSMexUj/0bKj2xrdH9RcjDxEMsTZSpAXsAlBt+9Zc
	 UrTEOAEWpmidIXFwvXzma1bXMvEMG76CSFAPCZCC9vD43C8T8HQ/QKizFnrr1WYOzf
	 0wemrLOafFfqkdxFyf9h1AOF8K1hEWyrUvY2bIxP1FaZxkesGx4ftl8INHmYYVjAzz
	 xtX3hfMcfFnDb4atgLunhnz5inMjD36td6/eGgbWplCS0Qo5zEBRAs9nFTibJaWcFh
	 0reJE9dOaanQVXzx8jtLCtnT5THwAujr0Mf+WcFqY+neK7Vh8MW2R8LrdDHFEDoZR4
	 gOXuTHmDF0GXQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6D42950068;
	Fri,  4 Dec 2026 22:13:21 +0000 (UTC)
From: Marco Mattiolo via B4 Relay <devnull+marco.mattiolo.runbox.com@kernel.org>
Date: Fri, 04 Dec 2026 23:13:12 +0100
Subject: [PATCH 1/5] dt-bindings: input: touchscreen: samsung,s6sy761:
 Introduce reset and mode-switch GPIOs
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
Message-Id: <20261204-crosshatch_touchscreen-v1-1-9f76ff10eab1@runbox.com>
References: <20261204-crosshatch_touchscreen-v1-0-9f76ff10eab1@runbox.com>
In-Reply-To: <20261204-crosshatch_touchscreen-v1-0-9f76ff10eab1@runbox.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
 Marco Mattiolo <marco.mattiolo@runbox.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1128;
 i=marco.mattiolo@runbox.com; h=from:subject:message-id;
 bh=lZ5ouKh0iTueeHLT1dIQAFKSnUP2Ace4cFJ3gTMPxvg=;
 b=owEBbQKS/ZANAwAKAXOPlyqe18XHAcsmYgBrEzr+EP1T4XWY0f/LQ3zCwfRxTOcZhRoaELLx9
 nItEB0ndteJAjMEAAEKAB0WIQQa0L7o5CIZYebcNTFzj5cqntfFxwUCaxM6/gAKCRBzj5cqntfF
 x+moD/4k3E6zWreL7Qaz+osL5TyalAnHbeb5iQcC3FNu0bzh0gQhzBX22NG+UAoN2giES8An4HW
 9sXjII306HWvHnuYGi+rVaniFJD2w3fUkDCjFAW0d0BY49Yged0WIAfPtUbHCDs3lvFclqTniCR
 nC0BLZpALACOoe2bMDP4m+DF3ScjgxNWDeK6+4LnsEkcapcS6wzO8LBPWT23RQVoa9MXwHFO8iX
 Y+YYquOj8d0VVdXbIlUq/j/lH2OzzdOI+itLlxFR2MZdtcUfVlHHsw/g6VmG2Ih8TorPUwSc+Ok
 T/FCv3hfdO35csvw03fVACVo4OfjF83Sjv96+Zjty1IoGxc/2MGLL88JLRuvJu9Yuq/3tVmDtly
 BoaPACj93rPESKg+f6Q16gLmRDUFRr0SVa0l2mPJDjawlDRXDzK3l8JGOjirqVdl53LznG7Of12
 bUSTFdoLnivMvQVoKkGTRxgiFjFGIGhcBxd4745I35iQhK3NvHxVKmdi0qFzSv121dmjV59tUWg
 jcya6FZsxAKMpQjHQMhAaHXLJ5VAxqFztWYXyTDnupyZFSxYAIZHh+HAKubTV+db47S4a329x7Q
 RDKyTNNHu3GAMzbPi97YfKzaSTtIims6EXlRYetAqsPsfcr0JZgP/UO+4P49pbawDm+fp87dqUY
 w40zDbuE9+usvFQ==
X-Developer-Key: i=marco.mattiolo@runbox.com; a=openpgp;
 fpr=1AD0BEE8E4221961E6DC3531738F972A9ED7C5C7
X-Endpoint-Received: by B4 Relay for marco.mattiolo@runbox.com/default with
 auth_id=1746
X-Original-From: Marco Mattiolo <marco.mattiolo@runbox.com>
Reply-To: marco.mattiolo@runbox.com
Content-Transfer-Encoding: 7bit

From: Marco Mattiolo <marco.mattiolo@runbox.com>

Pixel 3 XL (google-crosshatch) features this touchscreen using reset and
mode-switch GPIO pins.

Suggested-by: David Heidelberg <david@ixit.cz>
Signed-off-by: Marco Mattiolo <marco.mattiolo@runbox.com>
---
 .../devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/Documentation/devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml b/Documentation/devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml
index 1ffd17af3c53..6f9af51d8461 100644
--- a/Documentation/devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml
+++ b/Documentation/devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml
@@ -25,6 +25,16 @@ properties:
   avdd-supply: true
   vdd-supply: true
 
+  reset-gpios:
+    description: Reset GPIO (active-low)
+    maxItems: 1
+
+  mode-switch-gpios:
+    description:
+      Selects the I2C bus master on boards that share the touch bus between
+      the AP and the SLPI sensor DSP. Asserted gives the bus to the AP.
+    maxItems: 1
+
 unevaluatedProperties: false
 
 required:

-- 
2.53.0


