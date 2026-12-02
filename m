Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796248360;
	b=M97tPLoxoiLaqhHxCiFcbLeMhJRdbt148kdmblPp3HAZAEsOaRqiXLeVE/ovvVjLPEed
	 Q0Y+0jQhmqbhUNwzeUa8bAwhRPDF1eeA2p89585J4CwIKvYcBnw3DtqzL/vDoNnrUvEkO
	 DBJXMOrTbqQZ81vwv0xQQtdthBJ4kyOXZDzjFuDHBdDiDpw/JxmU4OBV9h9JjQMRS2hwu
	 SQVlzRPIdGw84Om14+mtVUrYEDoVOdxbRMNJ5aKFy0dQwo3oRTY7JUtMdkQsNL3MCvNo/
	 TrGUSedbyOlbvrLe1sPOfEZ6YUirDzkMItmRVUTkJ7G8FxWsi8ENlwL2N4hxXAJUjXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248360;
	h=Received:DKIM-Signature:Received:Content-Type:
	 Content-Transfer-Encoding:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=2vV8IvaF9xbvSkQ2O2RJsoeUv1BrEOUX6/qfzbWcmpk=;
	b=3vUXs6UUKfeuuh9pIBZrg5Ichhs440VDVBrA73MXB3FOEXKtAB5onv9KacPNvLyCbjgI
	 zwF+uO34dj58nOjcaVovI4/AyJRwyY8vm3zqbKztYa54nCS21apmv9vJUV5tksQZkpT74
	 S/P1ZtsobH/wNtwyoK798q4TdiyBlx+AtA1vFIcKoUfADyN+J9+V801nl0fzFZZGgtogm
	 HlGDjx+oR7Qy9eIXdtKPQ3fNEiuvTQDhzx6OQt5Eg61FIhoyHUJ8sqcsp7H2WC6qGt0f4
	 kqFgbtAUyeYAOxbbb/Vai1GTRj4kJntNpfwbYsArcUjgoP6YBMGF143hrp/D95IfLVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IrtMcqCE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B29E606A322;
	Wed,  2 Dec 2026 21:52:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IrtMcqCE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796248360;
	b=qlePWOoVjHpVjjwFof9uy5E4bl93PBn9SeVCx72tRHPjyP1KT51HVvN/7leF0QnUzPTb
	 HOMS3iWjQ0ufknDmhCneMyh2iZWv2PYK6ILMVPhotAItnbhpBi5jEJEOYIX+33i/Fr+sn
	 5h2KiIoRwnlqQh/KRKJpDTEddByXgWiUqezwzdSf4hsrIByGQRYbYYQrNt2RSLCRzQjdT
	 Tav5INu800nMi10afFIM1MYJ4r2JEjMS6EyDoxcwivwpUIkubVF9utLNdKgNgyF1l46UP
	 ZWcKzpgTUWalyD1IS87a5DeU/tZgEbUIOoQ+F7jwP3KljHM0apmwxBjy4g03mkqXmig==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796248360;
	h=DKIM-Signature:Received:Content-Type:Content-Transfer-Encoding:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=2vV8IvaF9xbvSkQ2O2RJsoeUv1BrEOUX6/qfzbWcmpk=;
	b=JBi8z2VyehKzkl4XqMkwlPFJ8xvC2CbnQGWpIa7D7ZEvWzv5tEllEoRmahMXAONkdpZZ
	 VeC4U2TZHM5RjzjhrC5mMsHqH6g/MB1750ZkGrR+nzJuah8n0pQk8VmyOy9p2BK4JCBW6
	 3UTWw418vsaPAL3eFNWwwJJ7o3b5cF57AnAYqt4NVYc5Fvuw7mpzQolv0YVvOygfkLhqK
	 qBuudd6M1JVdEr8GMtG9iQyLnQw+vq5j0c+8VPYMnbeRQZ3wY+JG4DtFAmyNBizXHU9iJ
	 SqPMKuHkaLKTzKLs7ymgz3iOTCLs61EJ3uF2OXmSW+3hNOJTUVzdMpjUTDtmFBVTyCw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6E6611F0089A;
	Wed,  2 Dec 2026 21:52:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796248359;
	bh=2vV8IvaF9xbvSkQ2O2RJsoeUv1BrEOUX6/qfzbWcmpk=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=IrtMcqCE4UQ5zViz/vqMtokjeI8+n3PCqS5h23tQefVZI98qpR3p4UjQNc+exrJ0B
	 6oFPxZNRUFhBEg9i2WQVjJipBTsPGnokN2pKj7YVt1A/fa+J19WhvitEikgg7yhbAe
	 y2r5C1A6OWtwRIyUvpFLa3PC7oO411d9fDXgtNT5LfPbOFFc3rfjdi3AZT3eZ5bx/l
	 MDbvq5uZ7ZicFYFuSOOxVphL6ANsr82e8BY6zR0ekAG6zoXkG3BTXppWzFpR1CRvk8
	 3F0i96X9YZdsfrmcm9SflnCKhQLnngICXDY4B0cRpzJ2+acEaKPNokoWJ+CCnmHWvH
	 3XEKjsqohwGiA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BFC864F694;
	Wed,  2 Dec 2026 21:52:19 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
From: Mizuno Miotsuki via B4 Relay <devnull+founder.crepuse.com@kernel.org>
To: dmitry.torokhov@gmail.com
Cc: krzk+dt@kernel.org, linux-input@vger.kernel.org, 
 linux-kernel@vger.kernel.org, icenowy@aosc.io, conor+dt@kernel.org, 
 robh@kernel.org, devicetree@vger.kernel.org
Subject: [PATCH v5 RESEND 0/3] Add Nsiway NS2009 resistive touchscreen
 support
Date: Wed, 02 Dec 2026 21:45:21 +0000
Message-ID: <179624792144.94024.11185562601429753102.ns2009-v5-resend-0@crepuse.com>
X-Mailer: b4 0.16.0
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2126;
 i=founder@crepuse.com; s=20261012; h=from:subject:message-id;
 bh=ivea5+cjpRT5P6CESkNzubxokJLNLiDBgIhZfOpgs0o=;
 b=owGbwMvMwCUmds2G2fVJ/hLG02pJDNkCkwW3HbtY9HzBRvWSJoXdn1NXOixru/9V+//iWwUPD
 hjk3rVK75jIwiDGxWAppsgyW5S9/FDzimtzJzTZwcxhZQIZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkY6BjrGDFycAjDVr94wMjz0/fBiwW4JA0nHjujeE8JTX2f+eKMbxMkxfVfB5o2ayfkM/8PldCf
 2XVuuUyZ07Vvi2/OfL50Ty98gsPSc1dPrHLXRxSwA
X-Developer-Key: i=founder@crepuse.com; a=openpgp;
 fpr=9B150777C283A8D69D90823E16D63C0345E46FA4
X-Endpoint-Received: by B4 Relay for founder@crepuse.com/20261012 with
 auth_id=1166
X-Original-From: Mizuno Miotsuki <founder@crepuse.com>
Reply-To: founder@crepuse.com

Add the Nsiway vendor prefix, hardware binding and standalone polling
input driver for the NS2009.

Changes since v4:
- Remove the review-attribution sentence from the binding commit message.
- Add Conor Dooley's Reviewed-by to the binding. No code changes.

Changes since v3:
- Require vdd-supply following Conor Dooley's review; keep vref-supply
  optional, including for the 10-pin package without a VREF pin.
- Manage declared supplies over the input open/close lifecycle and retain
  an outstanding enable reference if disabling fails.
- Use a named I2C device-ID initializer following the bot review.
- Preserve Conor's Acked-by on the unchanged vendor-prefix patch.

Tested on UNIHIKER M10 V1.2 with the real vcc_io regulator: touch, release,
dragging, open/close and inhibit/uninhibit passed. Tests used a validation
module and a temporary live-DT supply property; the final DTB has not been
booted. s2idle resume passed; deep wake remains unresolved.

TSC2007 reuse was investigated, but polling and raw-contact handling still
need separate policy and TI hardware regression coverage is outstanding.

The board DTS is a separate Rockchip series depending on this binding and
the previously submitted common I2C2 enablement.

Signed-off-by: Mizuno Miotsuki <founder@crepuse.com>
---
Mizuno Miotsuki (3):
      dt-bindings: vendor-prefixes: add Nsiway
      dt-bindings: input: touchscreen: add Nsiway NS2009
      Input: add Nsiway NS2009 resistive touchscreen driver

 .../bindings/input/touchscreen/nsiway,ns2009.yaml  |  79 +++++++
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 MAINTAINERS                                        |   7 +
 drivers/input/touchscreen/Kconfig                  |  10 +
 drivers/input/touchscreen/Makefile                 |   1 +
 drivers/input/touchscreen/ns2009.c                 | 230 +++++++++++++++++++++
 6 files changed, 329 insertions(+)
---
base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
change-id: 20261013-review-self-ns2009-v4-20261013-693ff98b425f

Best regards,
--  
Mizuno Miotsuki <founder@crepuse.com>





