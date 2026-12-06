Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796599187;
	b=AD7s9lngVkh2WeYR+/b1a3EvPBZmsR1pO9Ut85KlOUgFcbAXVF5l9qcu6wDlfpkyDmCT
	 hNJvXaVp+QkyjZuajUYeRg9yAH41imtM5Yknm5Tqv10/eqoSMVS88p8UQXCM3tjmv5AiJ
	 ETXFrMcpWylgcdiOM+jC+F/XHCbYjliJe7LZzdvNI3003654kKYeVPWSY7ZseMtVVGeUw
	 bEhLl5KQYrITjBeIGddb4NuMM/qfCnRbED3k5gHWToq5Imx6yGzhlqB9VXM4VTLg08M5i
	 I7Oid/Sl48vuIDeFr26RdnQV2HZjvY+lImf2fEnxrZeTolpTYFI2F/P8FU4Q5Oos+Nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599187;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=WP13eI6IHLUuF1Uw9T9dju3tiOp5Xk7HD3OjjOXK1LA=;
	b=jG5TTpbj2ndTLn/qWLyh6guIYGzCQSDtBSHJcdh3jFAnC6xpWDsQugJhB9n3Isiwhn1j
	 zcud8uF5rphd2etSoXl1zzvpiTkvY2hX/+EsUX00EIwi5NrvxaPsRcgo6GjJIW3zRH/8O
	 T3bvU+veyV1hGQnxXPEFJc5+bKUQYtVxK+/q8z4Awn3O1LCkASvm0hs0i586sP5WJL4oB
	 2GpjqGR/ceMULxkJgkShMrpwzRGC+I8GkKf6xmKnWXLIQfP5PlEdHmnJIIuCR4V7ePO7g
	 6dMjveRjyUr+i80IDonQneYfQrTxX/8BtNVb2PZQGGvpj0WrrsmMOUocgeG3+QK/tOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eaFLLT4K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC1B606A31F;
	Sun,  6 Dec 2026 23:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eaFLLT4K
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796599187;
	b=N54xvdQqRwQBwuxh8gjhfuFNUWiR7H6oIVrw6hlY42/yC0qZ3JfOQ4raI4FMvt/9QyTL
	 PFg/tb6YUPwn+1uOnWOs/R7kTfKl8FPlwW/2YTSFMpC+tP2s3b374B1g2yPeGzhhRliyD
	 H+LEe4utmtfx359AqdMAFocDbIzERsEOiNzc/9sJdtVBi1YoG1fS56Nd37NGlipFf2WIy
	 BJ77XWVfi/mwbiHW1nEWHR9t8biXhVW+mi/w09rh/9aB1ssLKCyv1nUd0nafH1Wn2VCtr
	 5Z5w2eoKqHz+34uP4a284Mk4lcl+3Zuz6NL8Z4Qcf22c57OF88d3UXds7GBFpdoqqcQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796599187;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=WP13eI6IHLUuF1Uw9T9dju3tiOp5Xk7HD3OjjOXK1LA=;
	b=p0ZnDcBJWoOfDGHtKDyreqjUJr2gshMqyCeChrjIrcNj4y7WA9ZUhmhRdAsP7A+2WyxP
	 GJkvpV2vovfvfFL0DYoh9h9jXTlqwfWAkmtTo8X/vPPNHFXvVuYB5uKJJMZMDe8U4MRYE
	 IDM7lX5gq7wuBUDsgfDPal3L8skzrtfeIyx9sZQcwyG0OslEP8Oy7XexgZczuYMXqD+Ti
	 I9ehL8rGn/jCb0ADhEKMkLhKVJ8rcXnQcVn4p8bXfh1DJ66qdaEL1Oa50ijt4+WhJqzvD
	 WWBLzyCaomN1ByMT+3AYzt21vCLkl9CAziyVdDvMQM8t7XylNLEMen4pxVCgP/xskow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7CE0F1F0093B;
	Sun,  6 Dec 2026 23:19:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796599187;
	bh=WP13eI6IHLUuF1Uw9T9dju3tiOp5Xk7HD3OjjOXK1LA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=eaFLLT4KiSbfmCTRfw2BvC+31TrVIYVSld5A+4U7tUVJ8zbYytg69m5XB28arrAJv
	 BcRxLA/xebkpywlFYqHDnQpRKODVEVPF1UpEJ/oeHWXDBlgz5tc/Isp1TLjTvo18aR
	 /OZbejy0RRVn1cLQA03P9UfoyQ3lDxaIcPeXe8x2/P4C3NvyoGhlBaWv8tIuIs/Po4
	 cfkV6AuhlvIYjg4SLM5tedqFjRCcP950+q0nrZvUFPBwYqnXx3lSN85RbUU7nEBpuR
	 eKixN0Kx5dEBGjxh2I2aqeT2/M7s9E5tJX4DUY4gwO4PPny3HTnZygLRg3ZwRdyYKK
	 MTVpk4bFBH+qw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EDDFE509C1;
	Sun,  6 Dec 2026 23:19:45 +0000 (UTC)
From: Patrick Fischer via B4 Relay <devnull+admin.tsv-stahl-riesa.de@kernel.org>
Subject: [PATCH 0/2] Input: mt - fix slot assignment when a position
 matches two slots
Date: Mon, 07 Dec 2026 00:19:41 +0100
Message-Id: <20261207-upstream-input-mt-assign-slots-v1-0-00bda65d2e0b@tsv-stahl-riesa.de>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNwQrCMAyA4VcZORtoF6ngq4iHWuOMuK40qQhj7
 27V43f5/xWUq7DCcVih8ktUltzhdwOke8wTo1y7YXRj8J4ctqJWOc4ouTTD2TCqypRRn4spBtr
 HFNKByBH0SKl8k/dvcDr/re3y4GTfKmzbB5oPtj+CAAAA
X-Change-ID: 20261130-upstream-input-mt-assign-slots-634ac6c73303
To: Henrik Rydberg <rydberg@bitmath.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Hans de Goede <hansg@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Patrick Fischer <admin@tsv-stahl-riesa.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796599185; l=1435;
 i=admin@tsv-stahl-riesa.de; s=20261020; h=from:subject:message-id;
 bh=LZCmF0nMfdeZJaq22Sep06sThAtZUtrsvRc+J0JzQ+I=;
 b=igumiNQtglK75hjDVAUp9ohKz80GP++vIXJaypoNN5T9baAG9vsXCYWIf/QO0HYX5JrF/GGNh
 Nwx5FOwmHsgCpSWyl06cNl4M2QGbzKaSZUAnWwmKbXDePWKg9Vlw2tG
X-Developer-Key: i=admin@tsv-stahl-riesa.de; a=ed25519;
 pk=D+v6EloYcEY9PIUHFyTM5sqcGIU/fIXzLUdkR8vjAtk=
X-Endpoint-Received: by B4 Relay for admin@tsv-stahl-riesa.de/20261020 with
 auth_id=1251
X-Original-From: Patrick Fischer <admin@tsv-stahl-riesa.de>
Reply-To: admin@tsv-stahl-riesa.de

input_mt_assign_slots() can give one position to two active slots when
both lie within dmax of it, and the last slot in the array wins instead
of the nearest one. Patch 1 keeps the nearer slot, patch 2 adds KUnit
tests for the case.

Found with a touchscreen driver in development (Maxim MAX11936, RFC on
linux-input [1]) whose contacts appeared twice or jumped for a few
frames when a finger moved near another contact. Tested with the KUnit
suite on UML and on a Nexus 7 2012 (Tegra30, ARM32, on top of v7.4-rc5):
the new case fails without patch 1 and passes with it. On UML the
existing input_core and touchscreen suites still pass. Not tested with a
real touchscreen.

[1] https://lore.kernel.org/r/20261129-upstream-touch-max11936-v1-0-6f98b121b56b@tsv-stahl-riesa.de

Tool use: the patches and this letter were drafted with Claude Code
(Anthropic) and reviewed by me.

---
Patrick Fischer (2):
      Input: mt - give a position to the nearest of several matching slots
      Input: tests - add input_mt_assign_slots() tests

 drivers/input/input-mt.c         |  31 +++++++++---
 drivers/input/tests/input_test.c | 102 ++++++++++++++++++++++++++++++++++++++-
 2 files changed, 126 insertions(+), 7 deletions(-)
---
base-commit: 0d4a5266e498ac7c25511cb1fa40d5f3c0a600bc
change-id: 20261130-upstream-input-mt-assign-slots-634ac6c73303

Best regards,
--  
Patrick Fischer <admin@tsv-stahl-riesa.de>


