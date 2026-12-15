Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797297001;
	b=4L6F3tNzcmgTGpsNrhnvPW1JWhb320anra325AJuc837UXjhYThmgeiXa7+ZhVtLFoMW
	 nhiWA0Mo+x8HWKwTXUSM6eFqdRxLzCxjYAPjL9C9bIkTCSeoKuRm7rdNiSl4a+f0cWVzV
	 bGY4Tciz6eIBgIzSJ/JOOtWT+W+y4XbmqwtWXbE9xxUYBb5/058sndXLIZ/M5phFLtR0J
	 wqPdi0riEguJpyMI3GbWFYk30t0unWefFrabXum9HYV6tcfFii3VEZ4hX/jPUB/Zzcjfn
	 w1Q+TjTFCEvZHD7YZV09HGSOEOopUdtjxUQB6uZt3GRlffBFhA5lU5M0OYlMlt4UsCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297001;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Content-Language:
	 In-Reply-To:User-Agent:From:To:Cc:Subject:Message-ID:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=InqX8QPhqO3YU4dMhyt1nyaCgm5c/k9eprv2NTG6A30=;
	b=1n3zcOw6uNeP3WE+GUw12e+4ck1WDrdDDN0Ii64s6AqZeXoj5clS5vIVHT3OQBtUA91L
	 xsxFDrUt2YE8PeOW9/E0tTDrylv0eQsmo5fafFGrB225N6EYxOeoubBWcAUrDzWnKdiqf
	 hey8EmMPFL4C7881QuRDu51SsMcdnKGWTLU4l1RanNboDTOxgGY4XjJBozI7etjsdq+hK
	 uqxlSLnEjO8+szmUSpw6mmRRlwd2L7zUX2fzAo0RJIbzX0MWJQlf8dVCBO6Qhs5TQzaE6
	 zXvh0bXqtERp4CuvyJTkIi2Z3+DHmWPedqA3pvjb2ROO3c1R54SGneeWrUaa1pk7QPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=salad.best;
	spf=pass smtp.mailfrom=rsend.salad.best;
	dkim=pass header.d=salad.best header.i=@salad.best header.a=rsa-sha256 header.s=resend header.b=gqjBc+jp;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=Yv6GFWY+;
	arc=none smtp.remote-ip=23.251.234.55
Received: from e234-55.smtp-out.ap-northeast-1.amazonses.com (e234-55.smtp-out.ap-northeast-1.amazonses.com [23.251.234.55])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A697606A322
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 01:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A697606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=salad.best
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.salad.best
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=salad.best header.i=@salad.best header.a=rsa-sha256 header.s=resend header.b=gqjBc+jp;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=Yv6GFWY+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=salad.best; t=1797297000;
	h=In-Reply-To:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=3Q5ua3AurQt8+H4KnQrklGe5LCRcIRJbqGxJ3Swy6YM=;
	b=gqjBc+jpmumWD35RToP9VWNVw7s+UjqIpEv7VMq6TkxfBXUQLWcA045c34zz6NnE
	ML0kTKcdmPv8uSK0gjzvPD9BhWnILmnIh3FGsgkVFTz31hZULE94DbyTDG/QJR4fRO/
	xsMJ6QZRJsvPNNNCDK/V3APKvyuZ7ZEKAjsfPE+I=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1797297000;
	h=In-Reply-To:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=3Q5ua3AurQt8+H4KnQrklGe5LCRcIRJbqGxJ3Swy6YM=;
	b=Yv6GFWY+jzrOCPqdk0VjJtUfIH42UIWre3jL1o/0HhJh1M5P++OHPqPYI8w0zX7L
	+OK1ZMBR9zv1qvp57JoOCdve+JpXgNTq4D6TFrpCvvR0bAQpXReVmw/rJYOlQUPX00d
	ALopjygi6Wi7FyKEwpPcsx0rFRoPeAxiw95Tmnqo=
Content-Language: en-US
In-Reply-To: <e1e437a68928e656f0cb1a34d174d5d2@gmail.com>
User-Agent: Mozilla Thunderbird
From: Tom Song <cucumber@salad.best>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org
Subject: Re: [PATCH] Input: i8042 - add quirks for MECHREVO Yilong15Pro
 GM5HG7A
Message-ID: <010601a2773fcdc0-9c9ad012-019f-4aa3-a163-bf655c4ce612-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Tue, 15 Dec 2026 01:09:59 +0000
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
X-SES-Outgoing: 2026.12.15-23.251.234.55

On 2026/12/15 03:10, Dmitry Torokhov wrote:
> Hi,
> 
> On Mon, Dec 14, 2026 at 05:36:03PM +0800, xbtom via B4 Relay wrote:
>> From: xbtom <cucumber@salad.best>
>>
>> The MECHREVO Yilong15Pro Series GM5HG7A laptop (Tongfang GM5HGxx
>> chassis) experiences an unresponsive internal PS/2 keyboard after
>> resuming from s2idle suspend, reporting:
>>
>>    atkbd serio0: Failed to deactivate keyboard on isa0060/serio0
>>    atkbd serio0: Failed to enable keyboard on isa0060/serio0
>>
>> It is not matched by the existing "GMxHGxx" entry because its BIOS
>> reports "GM5HG7A" as DMI_BOARD_NAME. Testing showed that i8042.reset=1
>> alone is insufficient; all four quirks (NOMUX, RESET_ALWAYS, NOLOOP,
>> and NOPNP) are required to keep the keyboard working after resume.
> 
> Did you test the quirks individually or in smaller combinations, or only
> i8042.reset=1 alone vs all four together? On s2idle resume i8042 does
> not reset the controller, and i8042.nopnp skips ACPI/PNP handling and
> can also cause i8042 to probe an unused AUX port. Could you please
> narrow down the minimal set of quirks actually required on this machine?
> 
>>
>> Cc: stable@vger.kernel.org
>> Signed-off-by: xbtom <cucumber@salad.best>
> 
> We can not accept anonymous or pseudonymous contributions. Please follow
> the Developer's Certificate of Origin rules in
> Documentation/process/submitting-patches.rst and use a real name in both
> From: and Signed-off-by:.
> 
> Thanks.

Hi Dmitry,

Thank you for the review and for pushing me to test more carefully.

While trying to narrow down the minimal i8042 quirk set (especially
when waking via the lid or an external device instead of the internal
keyboard), I inspected dmesg more closely with all four i8042
parameters enabled after a cold EC power reset. Even with all four
enabled, although the keyboard still worked after resume, dmesg still
showed "Failed to deactivate keyboard", "Failed to enable keyboard", and
"Spurious ACK" on resume (along with probing an unused
AUX port due to i8042.nopnp). Testing smaller subsets also continued
to hit resume failures.

On the other hand, testing amd_pmc.delay_suspend=1 (both on top of
those parameters and on its own with all i8042 quirks removed after
another cold EC reset) completely eliminated "Failed to enable
keyboard", "Spurious ACK", and the unresponsive keyboard. With only
amd_pmc.delay_suspend=1 enabled, it only occasionally leaves a
"Failed to deactivate keyboard" message without affecting input.

It looks like the underlying issue is on the amd_pmc / EC side rather
than i8042. I am withdrawing this i8042 patch and will follow up with
platform-driver-x86 regarding delay_suspend. Thank you also for
clarifying the real-name DCO requirement for future submissions.

Best regards,
Tom Song
