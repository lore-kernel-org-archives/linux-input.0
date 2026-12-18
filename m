Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797608916;
	b=X1R60uiJthYtrONmLuF3VXk32/QuhzPs7WbzQln/QkGi8Uv+VjdFHPsfESYwDvZOfylT
	 hA9V2LWgKC2OsMXYqIU5yf3K4uggxofRUszfqiw/K7Vvu2j4mYq7nyw1gRaNG8i9Z2O1P
	 QWibrXT9Fh/W8Z5rJ5MUw0gSjNCVppyzFcwrnfCOEvjr6t2krGFqwVlaY0P5ycfKW+r3J
	 iivz/LfEx3PPW+U6yKJh3VFTvWwx40E9YIBRUr/nB9dh4NIJhjMuSFBsZtYW4LhYpmaox
	 2m7QUq1e6nUdUwfFtc5hj4k4tdHw9pmfSXY+JmRjFOrX/IkZbYx0j4NBuBt/sh6QDMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608916;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=i1AVAbnLNPYFAjzmsUpMs7RTanB7mIzu7WDaK943tmw=;
	b=U7qb9/M6kGutXlamhXqw2ANHf5wsd8PK+zgk3bsTbW125LfbiViH6lF4ezp2EqZ9xQQG
	 l19lTU9cM64MFDqqQ+Omw4NtaZVU4s7BRCs6OFrM96fG94ov6a5rONpONN1hsc2kG7TYu
	 8m5t8j+XMbzreL/URWJj0PPWje6leKS4d0pwQmXwcwRLwavPdn4wu5i6v1eESKcX8weOU
	 L1gIzvKwuKyV3rrWn7Q4COpr1SAwxus5rqdMOHzIxv1gqIvv4XLvkhSO9tdPJcL0dU9Dl
	 hzk2vfYmurXriVb3yDpEsxpuIua1I6KVv2/1B7iVkT8Pz3EtS5lWLj6IXIc0g57uYRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZ5iSrrU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 911D060A3830;
	Fri, 18 Dec 2026 15:48:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZ5iSrrU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797608916;
	b=iKN9sekD4Fl/P7G1ctueC3X3zRSqImB1+UZtv3QPojhS6yf5e40a/gxmiG85Ej7x2ELK
	 6Wl1UVBm31K6F/OvhCNh4CHoa+oeQZAuYzSXSqgoUwlnz0KPsrMCzLx4kvUQJcoRq5sTD
	 ECKGvAT3JmA6QOnPkVCEV5pSlUdvFmK0eK1EubYxXLgyeLukFjE/LKvFNK60lDMLiiS3m
	 scbBKstrBNMfrappfwwNcRIBwDUuiIcJB21P3Abu0o97ywJcYMzYgtN4tuGCX4iBIDjKA
	 z/jFg+Op9VSK06R14LwE/F/pNi1C4aRX7yKDmmoSOKSCbWINxx5uQ3Gkdp6eTHOAngg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797608916;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=i1AVAbnLNPYFAjzmsUpMs7RTanB7mIzu7WDaK943tmw=;
	b=ImIY4cQCyAua9a4dY6T4rTM/hGiXzPhVc5efApAgquh0f7vm2BJAUTkSLDvH3og8Y2P1
	 miYBHMUNRDhD3pBkHgWbpLt82bqQJUFCPD5qf/hmryscIiPzMeeNHzdEedBF+bJ5wPQ/i
	 Emh34qs5gabiXub7ArTWX7vNDSpoc3z/LRFD75qWK0q9V6vYBzKoKN3JzmpHDlOtKYKWQ
	 Gzx2FDZuxU6/Q3gJmdX2Bn3jiRpl+HBV+xQCugQv5mxJk9K5sb9iDEUCaqNpAWz1pRSLf
	 wqzu+PEM3jV4hJ41sSlj6goutsH24GmQjU2bQyQZuexhzJ+ytmTSTramJvHhM30vzZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0BAB91F01548;
	Fri, 18 Dec 2026 15:48:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797608916;
	bh=i1AVAbnLNPYFAjzmsUpMs7RTanB7mIzu7WDaK943tmw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aZ5iSrrUykf80q2MZyteOmGEeT25Y6Nesto4aq7jtHfuEWgQE5oMAFjHhaaFHWb7s
	 w6pOujY04CYFQcgPA1TEblB62fq3Vfhq0WdpiU3+8xKiUga0Y+N9Z+i5VeOFmN6h8N
	 8mBmc23IvSasRjoHyxrz3bLMglxTUwpv0a0ZRlMvx6x8VpNuJvxz1EvJJbpjhCpOQW
	 NkQHyyapOnc8NstMH4q65vkfOxQsKFEET03tJ+chuU3Db9HsG4G7TpfvkNkSlONg0r
	 X6J1FftDWt1K0stztEYDlktDyQiPq0Q7ll8uS7qR03DBfRNtR7HXvFghC5UsHUI+5h
	 XokDLFU4S/8iw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 88671553B7;
	Fri, 18 Dec 2026 15:48:32 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 15:48:32 +0000
Subject: [PATCH v2 1/2] dt-bindings: input: cypress,tm2-touchkey: add
 cypress,zeroflte-touchkey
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
Message-Id: <20261218-input-tm2-touchkey-zeroflte-v2-1-3fd597b5c092@gmail.com>
References: <20261218-input-tm2-touchkey-zeroflte-v2-0-3fd597b5c092@gmail.com>
In-Reply-To: <20261218-input-tm2-touchkey-zeroflte-v2-0-3fd597b5c092@gmail.com>
To: stephan@gerhold.net, robh@kernel.org, krzk+dt@kernel.org, 
 dmitry.torokhov@gmail.com, conor+dt@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-input@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797608911; l=1046;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=O1XOXHws8IfIPad9z/MOdaBbKOJWM4SuCnUm6XvbPVA=;
 b=fY4nVpUGdtyyUuE5lzl3AvxmW7yNLyBwRnOgCnY0BL57YUx06o872Kj5BoAotrSJ8e/5d+6Yq
 ElZeYMRIyNZAtnm1pfYlc+R+MN+SCJt91Q5ta+rZ3lEJ4tTJ6A4pDzX
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

The Samsung Galaxy S6 (zeroflte) uses a Cypress capacitive touchkey
controller on I2C with the same register 0x03 status address and power
sequencing as TM2, but with a two-bit-per-key press/release event format
and without the TM2 I2C LED command interface.

Add the "cypress,zeroflte-touchkey" compatible string.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 Documentation/devicetree/bindings/input/cypress,tm2-touchkey.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/input/cypress,tm2-touchkey.yaml b/Documentation/devicetree/bindings/input/cypress,tm2-touchkey.yaml
index 52dca8b..949a134 100644
--- a/Documentation/devicetree/bindings/input/cypress,tm2-touchkey.yaml
+++ b/Documentation/devicetree/bindings/input/cypress,tm2-touchkey.yaml
@@ -23,6 +23,7 @@ properties:
       - cypress,tm2-touchkey
       - cypress,midas-touchkey
       - cypress,aries-touchkey
+      - cypress,zeroflte-touchkey
       - coreriver,tc360-touchkey
 
   reg:

-- 
2.56.1


