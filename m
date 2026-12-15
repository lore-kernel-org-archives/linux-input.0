Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378571;
	b=amNPKqwWbA/cWtj3Syv0va1UiIiE0y7W0tEmickyfI8nIzj1GvlPcaMJWgDoLxwjX0Zl
	 G0DYwyu5toGZijjkywZlCE1/26dZEarmCBxZlDdqkzhvGrrxCmyzk9QBbN2q1ykNFCkvY
	 01zzdPq/8bv9bRDaUXgsTk2OnnVCNY1x6qMEh0alS+GWus7hvTSTe9uJGHft+iY8IxHtZ
	 aCFFdryUKRQ0mKWhIs/AMEnKlLHbq5c/wnsq6lsTKXzdVaXMqMp6NKsVSz7bt4+B/Tnpw
	 UPIdjgoS5WUBImLDbhELInoJZN6LTsvIWOKlV+eeeZD/7tcNXfJ8BLhtaJgIZgT3R5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378571;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Content-Language:
	 In-Reply-To:User-Agent:From:To:Cc:Subject:Message-ID:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=A48A2ZvBdlUkZYXuZq1XkNRip9BiKliiU2VUmMVXa2Q=;
	b=E58mjaUYO6GbNa4HeA5dt7tX3QERqP49Ga0jY0H/nTBSLrPL78zRE4bMRolz6j3by+8R
	 Wn7IH5DcIjan/YNeDR6ysvsOtvREg+fquy0yAejr42nd24V9ghw1wF2BiDpg0i7kvBIxF
	 oUO2DXSkCGzzMmFyUQqwVTCv/wXRnmACwTW3x5s4Ju4XpaaRdIStyproqsjBgWa0ItsWV
	 kmo6io2qE/eLc2vLhpH1foKHkJ/s6zaWF7SeC8UrB0i9TQ2xlslBA8BZRwydvWVNnPL+F
	 B0Xu7BRhvIJikN2hQu89ci+7eda9vvCFr65LajAaLEv/OmIe/SlVf39O5xxnahrZpDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=salad.best;
	spf=pass smtp.mailfrom=rsend.salad.best;
	dkim=pass header.d=salad.best header.i=@salad.best header.a=rsa-sha256 header.s=resend header.b="T3/8NW2A";
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=kledL8wS;
	arc=none smtp.remote-ip=23.251.234.57
Received: from e234-57.smtp-out.ap-northeast-1.amazonses.com (e234-57.smtp-out.ap-northeast-1.amazonses.com [23.251.234.57])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5112606A321;
	Tue, 15 Dec 2026 23:49:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5112606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=salad.best
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.salad.best
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=salad.best header.i=@salad.best header.a=rsa-sha256 header.s=resend header.b=T3/8NW2A;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=kledL8wS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=salad.best; t=1797378569;
	h=In-Reply-To:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=r1rKGV2mM18HlkCiCxL3+xd9LylB1N5hbl3SZOo1Aig=;
	b=T3/8NW2AUhD4fmzpSbG5ujzYq41pvMDpz8M0I4pmBT/rep3ZHB6bAr2S+pXtNs+m
	hMxRgMO+isntxG/5Z+G7wfY1YR1UlD4MX9QOQL2aAqXpFd2WGv5xtboHfI2YhtXh6dQ
	NPNmq7Se7udrXNqItITsMPPJ0YeeILghlBVzoP/Q=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1797378569;
	h=In-Reply-To:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=r1rKGV2mM18HlkCiCxL3+xd9LylB1N5hbl3SZOo1Aig=;
	b=kledL8wSPEP9TUgG/pgC5A/zbtjn4bBE8UXPLhZXbvtWhnhN57QzwswiJrzVjtQc
	qVDDuHNl69Y7H+pm/Ua3Tld+iWkiPovbTf5hQUQFBGv2XP8OjFUdKbQ/RX535hJmflO
	2jJnwi07IghncWrOVUJpKYmeydVVMu7XBUiKhXow=
Content-Language: en-US
In-Reply-To:
 <CAP2PDzOKxjVfLKfd=kePqLqwyoscESvLrCvb6Dow4oBC2u=WCQ@mail.gmail.com>
User-Agent: Mozilla Thunderbird
From: Tom Song <cucumber@salad.best>
To: Curcble Forceps <mqf080@gmail.com>
Cc: platform-driver-x86@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-pm@vger.kernel.org, Shyam-sundar.S-k@amd.com, 
	mario.limonciello@amd.com, cucumber@salad.best
Subject: Re: [BUG] MECHREVO Yilong15Pro (GM5HG7A): keyboard dead after
 s2idle
Message-ID: <010601a27c1c7395-b4d7ee28-0c7d-4554-9ff7-2ef60477e189-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Tue, 15 Dec 2026 23:49:29 +0000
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
X-SES-Outgoing: 2026.12.15-23.251.234.57

On 12/16/26 03:16, Curcble Forceps wrote:
> Hi Tom,
> 
> Thanks for the follow-up and for pointing me to amd_pmc.delay_suspend=1.
> 
> I tested it on my machine (MECHREVO Yilong15Pro Series GM5HG7A, kernel
> 7.3.8-arch1-1, BIOS N.1.09MRO19) and it resolves the dead keyboard issue
> here as well:
[...]
> That confirms `need_suspend_delay` in `amd_pmc` works across both
> N.1.09MRO19 and N.1.10MRO28 for this DMI.
> 
> Best regards,
> Qingfei Meng

Hi Qingfei,

Thank you for running those thorough tests on N.1.09MRO19 so quickly!
That gives clear confirmation across both BIOS versions.

Looking at `drivers/platform/x86/amd/pmc/pmc-quirks.c`, "MECHREVO
Yilong15Pro Series GM5HG7A" already has an entry using
`quirk_spurious_8042`, so instead of adding a second DMI entry, we'll
want a combined `quirk_entry` with both `spurious_8042 = true` and
`need_suspend_delay = true`.

If you don't already have a patch in the works (and if the amd_pmc /
pdx86 maintainers agree with this approach), I'd be happy to prepare
and send it with your `Reported-by` and `Closes` tags. Once it's
posted, a `Tested-by` on the patch would be very welcome. Or please let
me know if you'd prefer to submit it yourself.

Best regards,
Tom
