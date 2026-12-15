Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323462;
	b=CD0UsmqAMfx+BRs9Cwmn5p6gyXpPlDERix3aUmcFkiVzbYnjn92fUS3K0M6sVDIVL7LR
	 z6B2NmT//4hIc+t7YYHSvLwfSxS7xQweBCiqNffSdnyMkRlFauY4wojz0H6+0E5kHzVSa
	 CODyqyrF1+bcT6g3GhhnBdVT/eChGfLkNAjbrb2Ec02tSVFuhIulEArolWklOjpfPbdq/
	 TRXo/mP5zAHx3GFkvmBUFfDI1OQXj4BRGwtlgBZmuipv1nLUkHS4bx6OxTxmoI6eto2h7
	 Dt35CQBvnF2l2vFL2NLDNRNRrTWI+6SihRPHyh+0RxaKGYS6uSqCf5wrIb8w6+bWF5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323462;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Content-Language:
	 In-Reply-To:References:User-Agent:From:To:Cc:Subject:Message-ID:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=0hzbXeKL2AZDbmNMsfKd+tEfHj7sWeyWoFh/sNnE4FY=;
	b=cpH/4cflHrccd5LkAeyNRUytmyyeuhCKkFen0xaS3+xJATWzStPNUAHZqXGl5nt9e7uq
	 9xRVfJB3SicHt+zRwiajutYGKOj/E+p+pNAjHZE2YsKBFkI4HrJdQ38r/z9tlT0RV8ktE
	 WEFftGzbsQPZdPNo7Dmg+5/78RWvTVYz8zprCzwrhpiXLcRMQemtzgZNJU5JHPRV/UGf4
	 dHy0h462OfC7b/YFjRRbF8cQ5z4UjxxbdUG2X5PWztoNW7u3Ldpff8W/1OELW1D6WitGY
	 DWrsrS416oTpYHB8cORXC1fm6q2UPCsFLfPpBBoDlF/nwNK1T+pzMJogWLZYLkd7bxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=salad.best;
	spf=pass smtp.mailfrom=rsend.salad.best;
	dkim=pass header.d=salad.best header.i=@salad.best header.a=rsa-sha256 header.s=resend header.b=C+zO8wim;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b="ZrS8MNh/";
	arc=none smtp.remote-ip=23.251.234.56
Received: from e234-56.smtp-out.ap-northeast-1.amazonses.com (e234-56.smtp-out.ap-northeast-1.amazonses.com [23.251.234.56])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31AA6606A31D;
	Tue, 15 Dec 2026 08:31:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31AA6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=salad.best
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.salad.best
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=salad.best header.i=@salad.best header.a=rsa-sha256 header.s=resend header.b=C+zO8wim;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=ZrS8MNh/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=salad.best; t=1797323461;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=1+yvPCdJ80dq40g5ID1VZhHshhS9ZtW3C4TLnqaPb/s=;
	b=C+zO8wimemw/XrzFPPSSgSbiyX46nvftSuNZAuheGs/7OvcEAo9sAtEkWKwSYLkP
	gQzuz7f/d6+UbIiW+3V+skxFESjoGIkw5oXQhquuVSeaTFD+xs4rMwLAVCEecbkENrx
	SrMt1Dero7uk/6sGdzzVvlTP+fYmkspAgdiOTiE4=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1797323461;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=1+yvPCdJ80dq40g5ID1VZhHshhS9ZtW3C4TLnqaPb/s=;
	b=ZrS8MNh//HmVDXp8gh2oTjI1nQsmY85MXq8lnWZZhQ9zxoALGP5SO38sMwISy+qo
	FgtSx7ui6R7HENvS9KSSuOJb/U1RkR72clI5IsbEFBcpBXXJTczJK10JJ8UPp3Y59u5
	08L9VDXql9M09nBwCiIDt2qcauF9Svi/ty641kGk=
Content-Language: en-US
In-Reply-To: <f8889b684bd17ba939427d1b83861850@gmail.com>
References: <f8889b684bd17ba939427d1b83861850@gmail.com>
User-Agent: Mozilla Thunderbird
From: Tom Song <cucumber@salad.best>
To: mqf080@gmail.com
Cc: platform-driver-x86@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-pm@vger.kernel.org, Shyam-sundar.S-k@amd.com, 
	mario.limonciello@amd.com
Subject: Re: [BUG] MECHREVO Yilong15Pro (GM5HG7A): keyboard dead after
 s2idle
Message-ID: <010601a278d390c4-9e9da017-daf3-44da-b113-6dd26814334e-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 15 Dec 2026 08:31:00 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.vkppJ9x5t2DuvdSH5ZXzANjr8AljdeBDpPuU9wM/nt7FZz0nJMqQ6CETtip9Jp2JB27nxEXwCxjs9N5jemIFowxwtEXGTBTzJOsGDpRL3CD+GBiG04VNk/Zw2zit5T+KZ+vVlOvqe2e7MPeudozrRkGEc465m/xb1Z9URKXy4AHOJgQBVVXJaafCB/FNurbr:1.ap-northeast-1.TOS0vxEE3Ar6ai29fkp2i/jb+l2iigajCGeLfF7S3sk=:AmazonSES
X-SES-Outgoing: 2026.12.15-23.251.234.56

On 12/11/26 03:16, mqf080@gmail.com wrote:
> Summary
> -------
> On the MECHREVO Yilong15Pro Series (GM5HG7A), the internal PS/2 keyboard
> is dead after roughly 60% of s2idle resumes (10 of the 16 complete
> cycles in the retained journal).
>=20
> [...]

Hi Qingfei,

I have the same laptop (MECHREVO Yilong15Pro Series GM5HG7A, running
Fedora Kinoite with kernel 7.3.8 and BIOS N.1.10MRO28) and ran into
the exact same dead keyboard issue after s2idle resume.

When testing on my machine after cold EC power resets (and waking via
lid or an external device):
- Trying i8042 quirks (reset/nomux/nopnp/noloop=
) did not stop the
  `atkbd serio0: Failed to deactivate/enable keyboard on=
 isa0060/serio0`
  and `Spurious ACK` errors in dmesg.
- Booting with `amd_pmc.delay_suspend=3D1` alone (with all i8042.*
  parameters removed) completely eliminated the unresponsive keyboard,
  `Failed to enable keyboard`, and `Spurious ACK` on resume, leaving
  only occasional `Failed to deactivate keyboard` messages without
  affecting input. It has also been working smoothly in daily use
  since then.

Could you check if booting with `amd_pmc.delay_suspend=3D1` =
(or writing
`1` to /sys/module/amd_pmc/parameters/delay_suspend) also =
resolves the
issue on your N.1.09MRO19 BIOS?

For reference on the =
platform-driver-x86 / amd_pmc side, the DMI
fields reported on this machine=
 are:
  System Vendor: "MECHREVO"
  Product Name: "Yilong15Pro Series =
GM5HG7A"
  Product Family: "HPT"
  Board Vendor: "MECHREVO"
  Board Name: "GM5HG7A"

(I also posted these findings when withdrawing an =
earlier i8042 quirk
patch on linux-input [1].)

[1]
https://lore.kernel.org/all/010601a2773fcdc0-9c9ad012-019f-4aa3-a163-bf655c=
4ce612-000000@ap-northeast-1.amazonses.com/

Best regards,
Tom
