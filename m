Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.72.168
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796168707;
	b=4TqKpq6GI7gH7DA1katGnYjoDgB8bJYWLiVwYnkJT++kjGuehpq3P9LxYJlNtMhqkTm3
	 lHytsfNZtPR1eZ91JoSbYjv4HSyDeppuvM/u26w7LW+DRU0SVJS0dknBBhwGJfA6hG19c
	 rk3/dKYN2TrBX5wD9rkhCJ1jEPoZ9+fOs9fjhkTUEENLrkE15kWw+AkGrL51KAI42L0Jh
	 6zsBRLXpatXy/A100jOPbBCNJgSnFUXk3OqVPaW/V7drfjHCZK7XWYoydc7+9XCiJsLrM
	 WZwlVihpqzqK/GfeHc/RUIt8Vvu889hHplt1O+v/6m9sXpDzRP59J42Ejfh/9kABDGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796168707;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-JNJ:X-Apple-Category-Label;
	bh=x66iGHkB1RiyRD3k5MllHSD5vPGpD/9djmjaIs60CvM=;
	b=0BVDKodLURwhoike6HklajJJSnujX4hpGm5bDd1/i/o0MV3seaYGKIx39YPw4C6/lmR8
	 Eq5FKGyWGADQ00VFmdHc+1ZrlVNDOpEqO5ANsxrDRjdWx+EhRVu17rTQjLqQCnChl+qMA
	 4qqeMf18kCpOKGqZQ3yIpg8UMcZWD06sdbm1ntI1wxnmhTPehFKF9RaDOfMMQt6O5kbfx
	 MjjGnWSFoLqETyPC/XfBsBzcas78+dRVIdz6PJWv4tX2YQNVV/QPBvZEExyCkG4uNM60z
	 YOrKZ7+NGSWqLou5rfmhCyrtMc7EaVgdUzArRfeFuCTLdxKdGGlczj2fYWTapf2za9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=sO+BoZSY;
	arc=none smtp.remote-ip=57.103.72.168
Received: from outbound.ms.icloud.com (ms-2003b-snip4-7.eps.apple.com [57.103.72.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E62CB606A323
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 23:45:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E62CB606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=sO+BoZSY
Received: from outbound.ms.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-3a-60-percent-7 (Postfix) with ESMTPS id C924518000A3;
	Tue, 01 Dec 2026 23:45:04 +0000 (UTC)
X-ICL-RepId: 01a233ff-6301-7462-91c8-754137fc19ee
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1796168706; x=1827704706; bh=x66iGHkB1RiyRD3k5MllHSD5vPGpD/9djmjaIs60CvM=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=sO+BoZSYUEKfTmG+0+RdZHCmqb1OK1Kh46Grrb68KY1OeQ1Ntbh2X7l6RSsC5zfdPZ06aUZQq47aGHOnz2s6PRsGefH+MiEWHQbm0HjiNXQWTeCQlmGfWMAwza0BVD6rPpN2blqykProKj8tMxuaLtgEMozx+6vjPZU5j1n8bNnEbuJ809QmgHxCCBLcjVUgtfJkgeJbZBhxMl4S54YugbwKT8dkWgZ52+QncoVd9JYt94xpSfq5GdHyJtAOJOElFEqNVj+wFvGerwqanqb7cJKHPiBnyA6VeRZ4qyhQknorxa5v6m14T+VpHMDz/MqXfj8pA/aE+EmWLnO6Z3Ez0Q==
Received: from komputa (unknown [17.156.208.39])
	by p00-icloudmta-asmtp-us-west-3a-60-percent-7 (Postfix) with ESMTPSA id 7B48C1800107;
	Tue, 01 Dec 2026 23:45:03 +0000 (UTC)
From: Cristian Mazzotta <cmmazzo@icloud.com>
To: aer@tuxedocomputers.com
Cc: W_Armin@gmx.de,
	bentiss@kernel.org,
	cmmazzo@icloud.com,
	hansg@kernel.org,
	jikos@kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	miguel.ojeda.sandonis@gmail.com,
	pavel@ucw.cz,
	tgu@tuxedocomputers.com,
	wse@tuxedocomputers.com
Subject: Re: [PATCH v7 0/3] HID: generic: add LampArray support via hid-lamparray helper
Date: Tue,  1 Dec 2026 17:44:50 -0600
Message-ID: <20261201234450.39120-1-cmmazzo@icloud.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <a718cd15-8206-443f-bb4b-798f54cafb04@tuxedocomputers.com>
References: <a718cd15-8206-443f-bb4b-798f54cafb04@tuxedocomputers.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: QIdFR2QEZfM50PVxc3sQQMnMP7pUY5mf
X-Authority-Info-Out: v=2.4 cv=dv9OmFg4 c=1 sm=1 tr=0 ts=6b0f5c01
 cx=c_apl:c_pps:t_out a=kRaGL2Q7qLiahLf3O6OaIA==:117
 a=kRaGL2Q7qLiahLf3O6OaIA==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=zMoZyIPnO1cA:10 a=VkNPw1HP01LnGYTKEx00:22 a=FseGFa0Ubrda8wqeEFuV:22
 a=rTYalSTkCNLXJ8AnNgZk:22 a=IdMPTVdII9hHJdoco4YA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA5NCBTYWx0ZWRfX8mBcxPmsGkXt
 38Df8zP+LUNmLqE75SLjfZ2VhEs3b+PsQ59qlndvmffYmgq4sOflPicNxl9yeOATeKXwj30gGai
 h7EMRg0vATWxhn8NTe0zr/425Q26sqWepaPEPLJySaN7YK0IRw5ibpvS5zhP3v9Ay1GfzW+FwoW
 l6OZ+gYRGdKI/NA41Pxxp7AZlIqLa3MQynrPpB0byKo6SE2aRWoPxP1x3g9fAU/DgCuyyt283ZZ
 rIytv+jsrH/HJBXG/FlauQ8CfliXTxf1qYKzqp43l/ujT7TB1i5cl8UaDp7jqSFIgLrhhLLT0W/
 ojv2wAGeWJk0DQQpizoEqGQK1z4pIzqbQsrPxqr3gqjuB7BZiUopEDZ3t4T7u8=
X-Proofpoint-ORIG-GUID: QIdFR2QEZfM50PVxc3sQQMnMP7pUY5mf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA5NCBTYWx0ZWRfX222gpGbrI/D3
 /US8fnHFSJPP32e4xynrHn9zFA2953jqNjnn02GlFlB0NwwiWIIOhas6Bq76NNij8tS6FfKBAz5
 KrN5NHBoZGAjnf7OB3blQiPOsWvpAiY=
X-JNJ: AAAAAAABniDZeOl8BpY5FLbzIKUFjsMqIylTDlBshNiuSquQ+y5TSz7WmquMHooHirdtnj
 VmDbbVTut6tAdhprsdCjGMSjIfT22o4RvimJjPiBvSxjV16k7qhEID1M2EmZpitjKP/azk
 XZWuipkygkfzlqrh1xVDROLnsiac+68sTffWmdCWM0kTmfUmU6IRv81ja6F4UzxGaK39NA
 M8fJ8Q4ulPDR7OjgGJ52122qtsRcjF37jgzOyhEieDaSKH9l8E1M5lgK2gCRPAp86YLZ96
 SHoTN7cOY3GSxMfZx/9h9h7F3uYnW9CSa0LCUyYvgQkkSkmolGhGz0x1p5uTr9GBlboRyU
 c+rGP5OE8huZCznexO/Yz7xaQy+mWzCTSdJXc9nlf1XHJzMhNXgtUbYwmOZAVi5qOH4mnK
 3y2XNeacvfwrxNclJ+pMvD0WhwmiG296SlDlzsudKQiRgjPvOBFbwxajuBGYYdVfd0wTip
 /JLuKFT75KOmbxPna/1nbSbGh+lxCQ/Wzv52fJAwiTk1FYCPtKB6F87UdvFmfTDKTQLeUW
 eXmgJAoQsHY3Jzi8yhUjLTjQtILpg2AECDwFpQQBrLG0T/iV1S7lchIpef4tXRGCs0ZgrB
 qW1QEi4aa715UXSJ2XRAupyrq6l6a/TlVK+yO98MN6TnehbZk0mE17EzQ2fU69EWSdDOIu
 xA/QH+YOpDrLVUjzhkb2nRm8eml6YutSsFo9mM0OaUMZLP1Cq8VS8XGhdEuSn23q1PQ6T5
 YaKYRifZhUSsKEbqEyqsyF7FoB167EExAqlO4r1Zw/XMgn4ViyCwgUSwh+JVZ2p4+vHSZc
 I6nx72Oym37UWYOvxdkWX45SnhqhPO/Nh0rTsMnhPi4kH3ORD92K5kdKYb5JPuW3UHAt0R
 ZUhTLsvQTs+BhTE9GUyFzqxBaw8JMNVxf1jLc/V7/ioNnYSL9g5LC5JGmOxENNk4nsRDAe
 UqKRRb9n1P+f+iF0nyLey+JtiE1v0DzimqkwbveTQZltg47DOG92I2vVZUeAt9Nhn5NzrU
 D0eM3u23pHmhnr8D6DEGe2/lCipDC4xSMRNbXlqy90qQaujGo0YYsOmWvFM2P5c5JtfQu+
 R/QcvDphVL/R8QVGQkmm/t/qACzi3C2oQc7w3sNpwzh5BK9Yr8wGGMbtKrl4xpiKR4xZ5m
 CzUz7TZXPBp43S+nvdKQ6pZohBb75YGRZeMCDUYvBFH/xGV6b8PZanUCUJt/E67ea+zHA7
 /KqDQ0LS6nCeZByHiFHVscs45xQOY/lTfvsrLiyHwWzc2l7SfOzzHg7VtFvRY64sjpEbqZ
 46nvgoJAKaS3jN3vK0NofHu10bgIifxJM=
X-Apple-Category-Label: MTAwOTY2NDY3NDc6JGNhdGVnb3J5JF9QZXJzb25hbCw=

With that response from the maintainers, I'll go through my parts of
this series (the uninitialized report buffer, the suspend/resume
races, and anything else in my patches that turns out to be real)
and either fix or explain them. However, I don't think I will start
until the 5th since finals are this week, so if you respin before
then, feel free to fold in whatever.

I do also have a question for Jiri and Benjamin. I have a working
fork that supports multi-zone devices; it's based off of Tim's v4
and I've been running it on my school laptop since August because
it controls the multiple zones present on my laptop and this
single-zone series can't. I'm planning on adding it once this gets
merged, unless you'd perfer otherwise. Should the single
rgb:kbd_backlight node and use_leds_uapi be treated as stable ABI
that multi-zone has to extend?

Thanks,
Cristian Mazzotta
