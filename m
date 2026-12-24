Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798082545;
	b=P8YWbjismimBKLolSaSzvShMLrDoOEXanDvp0GB3q1JlFVQIf/egcY5pqbVG0L6BycGy
	 jbUvSfhPyZZ4go9N2hO/QjnPEjfdpzLrF2zM11ObUymHZegeEjNajMzJVMUUCC8wA7OeM
	 FuT/1eDRQ8Fox08BWs+SFxoJLcB/6LYb10cUWP90ZxTF6I365bRIKYPmXu2cAaA0vnpPM
	 vCQR+tYHvL5MK9A3klXwPixL3P8Sh0vLcs8mwrIR908g3fh/btJyV2Bi9K86s/74lvvoj
	 1Sm/m+yOcyvWWCIDYV48Ty1W6tP2RkuHgDKmlQczEdD6gp0oBJQic5JjLbVYzjOsd3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082545;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mQqgAq73sQuKFVF3sxHXa0QU+R4qaFqnjrguE8mhRTg=;
	b=IWxuxaW5DU1ULkj3+U0gaRTBgvOM6sL0EpaR+Ir6gP2JqdjXmChEdBrayg5jgcfkW6Jc
	 QE42fC2KqsnPvBzt62nVumb2BZPpIBMHuU0c6rMZGbk2fXPHAS7xMF+YWUsWdASBpTgu9
	 abzbznqVxV44zrk87L8mtbhW2MqYSHVqpDLvryzodzTZ4ixW0wxh0DGCnhF8+eq0AIrsc
	 HSG7gO4bsCyAHIRPH3E+kfMIYTwx4tHWpIsqyvbt1zRhsQ41DJrQ5nWGDKaaWHe08Gf+A
	 mE0pA92yk7CPGozQQrt5gaBrE8CtcupAcPnMcb8Kiw84PimaDCsdqXyW0sUaCbXW/Og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XznIshFZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D0A606A334;
	Thu, 24 Dec 2026 03:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XznIshFZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798082545;
	b=w5lrY4+7USMRjTDz9qxGfIt+F3c+hZe0nMaCP/Em7dUzEnYO8/aKQ6wr3Ux/EsT96I80
	 aqJkn5T3BedfwO//KE7nnsoV1TpbuZqOD7BbqyKYM54zNKY3hZjtPZm+zmpjSI4e5KL4d
	 roazMgLs7wKC25FHOEmlyxXAIUTJLOt8WGe7wgrN5kL6Lx2jNeb9p6vpZPqFwgp/Gw6ui
	 UVtjN+eP316+0mtWbEQ0zBdQycqn6DCQzIcaLsfi820Px6ITtHXUsIfSwI0v5HwWidldf
	 c+/Yxd0wflVBNaPhR/E3Le2gtXxL7mcuiG6osT14d5nxjhacAyQZE9aeABxMSbClSaw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798082545;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mQqgAq73sQuKFVF3sxHXa0QU+R4qaFqnjrguE8mhRTg=;
	b=ROYLIHxskzTrF0E10Eqp9j6UaZ3nzduudC78X7QiODFG0j9wq2Yb/1BhFpFr7hFTOQ9I
	 UJWovIlRYha0wOOGoxTwMxR5dpOqVKr4x3KypE4VQudUwQADxPMPrBX/yEKdieRbpxVjs
	 wbcNSAdy8wgCIPyRaWFbajthNrNzbRdsw0Q3wJP6XWzqkURzpu++Bbu1oprfVJJqUbsmS
	 HZrQO79dtBrUXUewKhbR2pY4FIBuG7wv76ap6hGWzZc+yFMyJwbcdtPomE/wF9QcglzFc
	 lSA3bsTNWb/pI25QtewclHFpF7yXrn6cktxxMWmmgM2sJn3BrJH4/d+QIMBM6h016DQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 82BE91F000DA;
	Thu, 24 Dec 2026 03:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798082545;
	bh=mQqgAq73sQuKFVF3sxHXa0QU+R4qaFqnjrguE8mhRTg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XznIshFZNAm9519RI5KeXDEcVKkmm0tHv8Ks4sd3aVOPaQkEe+EOeug1z6y0waHlz
	 zDz+GSswP7A9E81Ub9FlOU6oh4fD9zoCl8PWEc5I3VsLWttt/U/Ltg3mXkdxhnAs7L
	 8VClPy/j0kay6Uy52Xdss3TR8eaLzBLtI9FqXXpajlcP7HCkWXE5llyKkgf3oFOc5c
	 xSecw04+W0PgiKh1A0TB1mK/3xdRbQZIdnlfTLInLXXf86J3vIHAIAcG/DzFEI4Yfd
	 SyoOfbgO9ETfYGcCf+CNhQCAaUmxwnBtEn/SquZfUKjXaTIpFrNO3l9lhCu5WCOPEk
	 U3QR6ANSjf1Ow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 14B28572E9;
	Thu, 24 Dec 2026 03:22:24 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Thu, 24 Dec 2026 03:22:23 +0000
Subject: [PATCH v2 1/3] dt-bindings: input: syna,rmi4: Allow wakeup-source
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
Message-Id: <20261224-b4-rmi4-wakeup-v2-1-a8e05f66d2ff@enser.io>
References: <20261224-b4-rmi4-wakeup-v2-0-a8e05f66d2ff@enser.io>
In-Reply-To: <20261224-b4-rmi4-wakeup-v2-0-a8e05f66d2ff@enser.io>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>, 
 Matthias Schiffer <matthias.schiffer@ew.tq-group.com>, 
 Vincent Huang <vincent.huang@tw.synaptics.com>, 
 Abel Vesa <abelvesa@kernel.org>, Casey Connolly <casey.connolly@linaro.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Roman Vivchar <rva333@protonmail.com>, linux-input@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798082543; l=1048;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=ZBX/2XWcgFPx21LDXV2oHGqtpeOIltHMBU+NqCN9XRY=;
 b=+l2LzUpir/Bs52+KYkpDbXuzSGUupc48+Z8JgEaQGLDnFNIq+ooWIqpjZLIIsju/6f8Q9q75q
 OrhkQDwUJ0HA57MCHqtp7n+O3OH2/r51h5Xdvjwx7cKZyB+JOMb6jG5
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

An RMI4 touch controller can wake a sleeping system: while its supplies
stay on, the controller keeps sensing in its low-power mode and asserts
the attention interrupt when the screen is touched. Whether that wakes
the system depends on the board, which has to route the interrupt to a
wakeup-capable input and be able to keep the supplies on.

Allow the common wakeup-source property to describe such boards.

Signed-off-by: Erik Peterson <emcp@enser.io>
---
 Documentation/devicetree/bindings/input/syna,rmi4.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/input/syna,rmi4.yaml b/Documentation/devicetree/bindings/input/syna,rmi4.yaml
index fb4804ac3544..34bcc25135e5 100644
--- a/Documentation/devicetree/bindings/input/syna,rmi4.yaml
+++ b/Documentation/devicetree/bindings/input/syna,rmi4.yaml
@@ -57,6 +57,8 @@ properties:
   vdd-supply: true
   vio-supply: true
 
+  wakeup-source: true
+
   rmi4-f01@1:
     type: object
     additionalProperties: false

-- 
2.56.1


