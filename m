Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323009;
	b=K5OExU92GR165AqrfNsPqsXddEIHHOGWVCtQJtHQ1Bm4Z27NeTFTCebhxmJu6yV0G2mg
	 suaRxszeUZQlTZs2zkjhXzO9H9mOWfnkw1/S7CJ9iWmmHJL33qjtX+NHjumHFUHrU3WBk
	 feItV0NQLyHqSxZWemwt04XNCTnKXSdrfcoHPxEc82i40oZGBNwSMdb9dTWGgJ38OJtXI
	 5MdOHcqInUNvalDXjbp76Rzkmomriye8uiGa7VijKJ8uAXPXvZ3U/g6SGbhFd/L4lQpii
	 BmI9e6PQUO46iVH6NSuUuoXsECOzOkmW3oi63yzDhcRa1pHYd66/Om0lrYKhXa4CAdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323009;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Content-Language:
	 In-Reply-To:References:User-Agent:From:To:Cc:Subject:Message-ID:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=0hzbXeKL2AZDbmNMsfKd+tEfHj7sWeyWoFh/sNnE4FY=;
	b=Grzbq/vL77eC1Na9M0x2YYxIpey5BG6SS7PtugpPmURGYXxOqItOvtjSroplWLiXrKNl
	 JAKvo6Phz4SG9MzlyUtycDkpLcvN6yHffLej8W+RvkxJIgD/9iS8wDIirQQ0OJw/+zDFi
	 l5juVS0tMNq2ngX4NRTsKI9Am17FYaimf8GwHm1JiSnoiUrJ8R9hvwVM4Cb9RysuMwkpG
	 kKl3cqV2y5rxAxNEVr2oA9jCD+ODO0AIu7l2+uBeogsU536TLLh/QKWaA+MkH7r11ZQSz
	 3al1hOcjxcCodjjK3CA5PZF5KfFnX9ZZHhR1NQLvGt5JXJUCnaWSw/hyem7Grlqi62g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=salad.best;
	spf=pass smtp.mailfrom=rsend.salad.best;
	dkim=pass header.d=salad.best header.i=@salad.best header.a=rsa-sha256 header.s=resend header.b=u1PNxEXU;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=gW074blp;
	arc=none smtp.remote-ip=23.251.234.61
Received: from e234-61.smtp-out.ap-northeast-1.amazonses.com (e234-61.smtp-out.ap-northeast-1.amazonses.com [23.251.234.61])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B768606A31D;
	Tue, 15 Dec 2026 08:23:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B768606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=salad.best
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.salad.best
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=salad.best header.i=@salad.best header.a=rsa-sha256 header.s=resend header.b=u1PNxEXU;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=gW074blp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=salad.best; t=1797323008;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=1+yvPCdJ80dq40g5ID1VZhHshhS9ZtW3C4TLnqaPb/s=;
	b=u1PNxEXUSa0agm48jiW6I+Td3xJFIhxO6eoWy84+8Fpwa9wy9K1QXJq1LsEXkBnF
	ipLZqJ9jnnnP/V0YZdJtznMpqPpGxbPxPWF+VWp1ZLjP714Dl7EER/wpwQjTunnYZcG
	utF+DXdxVW3s1aJ/zdUdrwAdLq+dgBkN/73W8rTg=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1797323008;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=1+yvPCdJ80dq40g5ID1VZhHshhS9ZtW3C4TLnqaPb/s=;
	b=gW074blpzl4HhjcnE2TIgE/PzvZhbW4wC4Yp3lMRPJik3lf48i8Zt3tzTx+sNdNa
	ULsA4WZ/eG0b1X8jePq8DGWuQszQ+rmyFiOHGn7lx4M+bGPAi22t25nrWB0NNL5AimJ
	Iox5HaBbg36pjhAcw2zgsg1NZfYNMZ1/ttZyiodU=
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
Message-ID: <010601a278cca753-6eccede7-0bd4-45e2-90ea-59fd3575b90b-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 15 Dec 2026 08:23:27 +0000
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
X-SES-Outgoing: 2026.12.15-23.251.234.61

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
