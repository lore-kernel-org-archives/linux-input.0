Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.90.84.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292329;
	b=CnBiX6IRQfD2ocxL9GxTHx0UP2kXIk/tVSlF4zNOE+EunWVoS0WzevwcDDXCZNmyRT5Q
	 rpUpf+6yHt7sJUrXCpgZ2hecgFznNsGvJEXLM36lgwhYm93GaXmFt3C+SIrl4MOS3EEPZ
	 2HTkVMa5oGC/eFBmkMj1SmIyNNzwnQouoTBA8hhWf5+eONxZMz8XxsezQ6E4iX5YDoMHZ
	 MImjMT4xeJg1kKy0KCd2cGsFjDuVZY02KKHqinZ0MZTn9LDW0ASjiwO8FkY0DbiJViQeY
	 ZL65aHUlSdPfAX23hGndxwNCkbbCvemU7VO0t7y+xT7apNjnM+ujyadyCvHyU0mD29g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292329;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=QFKlcyxLMt8UB68tfmP+PSqL3WGSMzZKmegXLWkg7/M=;
	b=cByVGSucMvi1AU8W5Q8K++hexkOpxLGXKWK2m+sYtZ6I6df85ub+tWswYPwd8zYmtSEr
	 gXunXuLP1+QbPv7rLLDNG0eRCpS6w1ees2avYreTSMNDKtujck0Ei0QhXZH2nbYW39Raj
	 cCUjgqTnycR75o9+qTLBCirlBvvpCDn8XTON64ccZCDeQqu13ly/eMa4lc3TwN4LGAgSa
	 LM9Wn3Ap/kBoafuxQRdehUzs9piXpz3xp9RTVkntWdBDorJelk4PMXfJKuWfY8pPV5bwi
	 OyImeMs3CTo97hRFbHGi4ZecsG/jwgnBFDpqkz+HFsgX47NUGNZapF1opduslLi0DcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tuxedocomputers.com;
	spf=pass smtp.mailfrom=tuxedocomputers.com;
	dkim=pass header.d=tuxedocomputers.com header.i=@tuxedocomputers.com header.a=rsa-sha256 header.s=default header.b=AamhyeRq;
	arc=none smtp.remote-ip=157.90.84.7
Received: from mail.tuxedocomputers.com (mail.tuxedocomputers.com [157.90.84.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD822606A322;
	Thu,  3 Dec 2026 10:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD822606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tuxedocomputers.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxedocomputers.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=tuxedocomputers.com header.i=@tuxedocomputers.com header.a=rsa-sha256 header.s=default header.b=AamhyeRq
Received: from [10.10.11.130] (business-024-134-105-141.24.134.pools.vodafone-ip.de [24.134.105.141])
	(Authenticated sender: a.erhardt@tuxedocomputers.com)
	by mail.tuxedocomputers.com (Postfix) with ESMTPSA id C834C2FC0059;
	Thu,  3 Dec 2026 11:05:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tuxedocomputers.com;
	s=default; t=1796292320;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QFKlcyxLMt8UB68tfmP+PSqL3WGSMzZKmegXLWkg7/M=;
	b=AamhyeRqv7EEdCb+t/Ud0npw+bHgyrQHIFW50jHoMLVh51LlyLiqFxLM2amG+H5FnjtAav
	Rb75h/inyiGFRT+/ZWAbeOHfNufyu1pRbAoCu61C2t63POrMuZjeGHKeqt4guXLlNGil44
	sjdyZChzacWgiC4EUzPYz+EzzUMWxGc=
Authentication-Results: mail.tuxedocomputers.com;
	auth=pass smtp.auth=a.erhardt@tuxedocomputers.com smtp.mailfrom=aer@tuxedocomputers.com
Message-ID: <d0a8118c-fd4b-435f-ab66-a41e424edce4@tuxedocomputers.com>
Date: Thu, 3 Dec 2026 11:05:19 +0100
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 0/3] HID: generic: add LampArray support via
 hid-lamparray helper
To: Benjamin Tissoires <bentiss@kernel.org>, Jiri Kosina <jikos@kernel.org>
Cc: Cristian Mazzotta <cmmazzo@icloud.com>, Armin Wolf <W_Armin@gmx.de>,
 linux-kernel@vger.kernel.org, linux-input@vger.kernel.org,
 linux-leds@vger.kernel.org, Tim Guttzeit <tgu@tuxedocomputers.com>,
 Werner Sembach <wse@tuxedocomputers.com>,
 Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>,
 Hans de Goede <hansg@kernel.org>, Pavel Machek <pavel@ucw.cz>,
 Rong Zhang <i@rong.moe>
References: <20261020-hid-lamparray-v7-0-47418b667b47@tuxedocomputers.com>
 <a718cd15-8206-443f-bb4b-798f54cafb04@tuxedocomputers.com>
 <n4r1s38r-r33s-10ns-23r2-s32qo4n6700o@xreary.bet> <aw7aOP1a0Q5x9l-N@beelink>
Content-Language: en-US
From: Aaron Erhardt <aer@tuxedocomputers.com>
In-Reply-To: <aw7aOP1a0Q5x9l-N@beelink>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Am 01.12.26 um 15:38 schrieb Benjamin Tissoires:
> Hi Aaron,
> 
> On Dec 01 2026, Jiri Kosina wrote:
>> On Tue, 1 Dec 2026, Aaron Erhardt wrote:
>>
>>>> Add a new hid-lamparray helper module and integrate it with the
>>>> hid-generic driver.
>>>
>>> Since this has been sitting around for a while without any feedback by a
>>> maintainer I think it's valid to raise the question whether this will ever be
>>> merged or what changes would be required to get it merged.
>>
>> Because maintainers are swamped by all the LLM-assisted patch submissions 
>> that we're being constantly bombarded by. Please be patient, thanks for 
>> understanding.
>>
> 
> There's that, but also sashiko expressed some Critical and High warnings
> in its replies. I don't think we should fix all of Sashiko's remarks,
> but we better tackle the potential leaks with a second pair of eyes,
> because otherwise there will be more CVEs coming your way :(.
> 
> Some of Sashiko remarks are easy enough to respin (uninitialed buf[0],
> memset to 0 or reset in error path) and allow to have a much better
> driver. And again, we don't require all of Sashiko's comments to be
> fixed. Some can be just explained that they are unlikely to happen.
> 
> This greatly reduce the work we have to do on each patch series if we
> (maintainers) don't need to understand every Sashiko complain and
> analyse the validity of each of them.
> 
> Cheers,
> Benjamin

I fully understand that. Thanks for your work and putting in the effort to
maintain this subsystem despite all the LLM noise!

The unfortunate situation of this series is, that when I took it over at v4 it
was apparently already going the wrong direction architecturally (despite being
functional), but there was no human with experience in the subsystem giving us
feedback until recently. There is no value in fixing Sashiko's concerns when
there is something off at a deeper level. Yet, I understand that from your 
perspective it makes more sense to wait for all remarks to be addressed first.

See the thread with Rong on his recent patch series:
https://lore.kernel.org/all/46649abf4d02743350f4358ca9ed4adc8be573da.camel@rong.moe/

Earlier feedback would have been immensely helpful, especially because I'm
quite new to this subsystem and this is not simply a regular hid-driver.

Since Rong mentioned in his series that he has his own implementation in a
local tree that would be a much better fit architecturally, I would suggest to
pause or even stop work on this series in favor of his.

Best regards
Aaron
