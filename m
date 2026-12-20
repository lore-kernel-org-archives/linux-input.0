Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797757506;
	b=Is+y+NtsyZfGFQDtgWjzXZyw0hLn3SeI7jRVAlXKchPiQTc77q7UZaXQF0FZhyydbfMY
	 eYPGZySEwJDJhe2exZYjWshnYJ36zLZ5iyZq2bg+/GVgQceaqNogURS6BGwqqUKEw8jrY
	 1MjPoA6mWlm1hW3GdZYQGqOPrbNviVeXKi2cdPaDvvxhPGcBwd6zO8bv0c+vh25txp6LM
	 dQ2BJ2k8u/d2XjwMWDjM4D0CuR5ZFYBOn/2Le8j2zKEkC0jP/Er6hUaEoNuyB/fFstBGJ
	 fBMQk+r4+vumkRFtMTqBSBZYDixQgYQWZmWmwTAGyadR5GhxqQWahByQEGWlJpbhiWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757506;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=1+qvuqhOObDq/NipLWrzKiYJz7xe2qZaF3SFur8d3Y8=;
	b=aAt+ufJs593Tgm79G9HTRaX4LuXjBYAetGQ/tCKIzcb8FW3xCId2/vBLDRKgIfCqNUr/
	 0TOP0kdCKtJh2X8uDKmGuI91Rkp1CJeTudDOzGlyA03wmOh+sF+PvdeBydE3bx/0CmyWa
	 lDLutDa8SLK9BziTPOcJjI0oY+3hzZnmuwcW85b5Ad97g3NJNc9EQRl2oLT8H98uzpZ9G
	 XEFyDf6Mrh6a5Dpu6lcrfVQBTIAkbLw+S7Jr9IE2a+nkjY3T9XQ9jrkvwq+3jcM3qgSIB
	 u5GW0+db5IIHkT2XPCgsYRUhvP4/tpgx00mGxvT3DLRNQ4mQMlcmjQYkmYM5zAH0W/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPpRjJi9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E1F606A31A;
	Sun, 20 Dec 2026 09:05:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPpRjJi9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797757506;
	b=yqmF1/8CnYpPtYCJmwud/xfqOiKJXWGLLTx7So674Do5Py+AmqmvllMYoDDFk6iUrwS3
	 L/NnzyCT86uAal2C4wKvOlMt1cLsR/w3MGZSPHpkOKKhojGZt7Tgpz3l3ZMHX8R66EJgy
	 rK7zCf20rSnYVU1SF2wGZiLMBeGXljnl1dABrJ7CuWN5czIDtEi6cP71i43cGmCBSGN3+
	 hWzXUTzLxG4O7zRkcqS6hqFiina6hhvWcQHpkR13Gp5B2AA3H5mR/LpA21vec4aZwXUUf
	 pk7RixIY1yG5Hx/+2g/rzEYyhd0JwhmOku2LdxabZd0Uu7jj+WuUotMeB2oTa8AQnEw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797757506;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=1+qvuqhOObDq/NipLWrzKiYJz7xe2qZaF3SFur8d3Y8=;
	b=u/9Y6IuuofvWvUSGKt9VvH7DyB8c4QcGY/nwC7REv6dhWe758LGa8SdDDGGz5NOhwNhr
	 ALdxUWs8iJCoMUpsX0pggwkz8CmMBHzM7rfuYWAXMZyxtOc9DwKGYy8X9RkiQB1DC0XSI
	 A7p0owJZQLNIPgyvMiE854PRD0Sv99b/Md4BJa3SKQ980mSEFROvmPzASaovIxoJn9zYt
	 G2JWU+ktoELJ+vcAlV7ypzNeiPWVAuFQukfnu9c60o7WK3iWhpN9HqFgRZ/9Xzy7V86IQ
	 wwzfBOHH1o5JgD+ofTRkwxHRLkjXsbq13Jjsz7ZxBXZh7YtnvVDRfnQtM5RN82vp6SQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 04A901F000DA;
	Sun, 20 Dec 2026 09:05:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757506;
	bh=1+qvuqhOObDq/NipLWrzKiYJz7xe2qZaF3SFur8d3Y8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=gPpRjJi9oRSbO0t/+Qc/gJUakCe4OOjIazN/nBF1SxftXy1VsQvhGrh9n/ICklMap
	 82+sPyey2cdi4b/aE+NxYXi2pJEBPQQKYSXS0FkDgGsHrRMffIEhKxg378w3PiZRC3
	 XJ9M7ieYAuqaAM/YJlMlIrKYi446gbsB6w6XsOOXSPSLraNEO+5ZyqKLPXdr4afROG
	 FRWMvwcQOL2OngXnOAw+w/N6ctXEkGWLZec1CtfQKEPx5WEy4RU9lMu0CrzbXnGdlo
	 mk6DoyYeQyWfRlT5YGobh3ufTW/UilvkLMGYADJ84SSoRumTWaCjcRYotygnEes5Sg
	 ZrL01YXJLGC3A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5612055BE5;
	Sun, 20 Dec 2026 09:05:05 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH v3 0/2] Input: tm2-touchkey - add Samsung Galaxy S6
 (zeroflte) support
Date: Sun, 20 Dec 2026 09:05:03 +0000
Message-Id: <20261220-input-tm2-touchkey-zeroflte-v3-0-bffffa0a47f3@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2NSw7CIBQAr9KwloQCFtKrmC74PCxqS+Vj1KZ3F
 63LSSYzK0oQPSTUNyuK8PDJh7kCOzTIjGo+A/a2MqKEdi2lBPt5KRnnieIcihmv8MJviMHdMmA
 JTGndso5KjWphieD881c/DTunoi9g8jf5NyLcS93mXUNaJcAmTJPPfUMM1UaAEE4qXv9H21nFh
 CJcVnIgrOUaKEfDtn0AyyX6U8sAAAA=
X-Change-ID: 20261220-input-tm2-touchkey-zeroflte-8e3abb13628b
To: conor+dt@kernel.org, stephan@gerhold.net, krzk+dt@kernel.org, 
 robh@kernel.org, dmitry.torokhov@gmail.com
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797757504; l=1368;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=NIg94x+zVO5fdIklrRQn48++kxXRJ/JLGOX3qRHnDyI=;
 b=5logLsrV6lnb/ZVgCUB+UVs+cXyjddR8UUOLbhdL4mman6C3smt9++jyVWgSMq+xVUrDt/MqQ
 QYJELz0ZLZyDX1nZ5wyrTAsz/OLepjz+A27FV+Pjgd18Q04LzabQ5Xu
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com

The Galaxy S6 touchkey controller reports two-bit events per key in
register 0x03. It shares the TM2 power sequence but has no TM2 LED
command interface.

Changes in v3
- Drop the private key state and suspend-time release loop as suggested
  by Dmitry Torokhov. The input core takes care of both.
- Keep the binding unchanged and carry Conor Dooley's Acked-by.
- Rebase on v7.4-rc7.

Previous revision
https://lore.kernel.org/r/20261218-input-tm2-touchkey-zeroflte-v2-0-3fd597b5c092@gmail.com

Changes in v2
- Ignore the reserved two-bit value 0b11 and emit a sync event only
  when the controller reported a valid press or release.

OpenAI Codex assisted with the v3 revision and local validation.
This revision has not been tested on hardware.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
Jiang Tianyou (2):
      dt-bindings: input: cypress,tm2-touchkey: add cypress,zeroflte-touchkey
      Input: tm2-touchkey - add support for cypress,zeroflte-touchkey

 .../bindings/input/cypress,tm2-touchkey.yaml       |  1 +
 drivers/input/keyboard/tm2-touchkey.c              | 53 ++++++++++++++++++++++
 2 files changed, 54 insertions(+)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261220-input-tm2-touchkey-zeroflte-8e3abb13628b

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


