Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291594;
	b=dU4mYcXXvrhXN51WFJewX/rDb7nPp53kHTZe/Cxx/x+dIEOdIpq3guZj3fXNDoZx+IMD
	 7DjXvovSOr7EV63Ma5fNSe1edwl03i5atZLplr0GrMJm5YjkV9JVYpVLX/Wlbo29UCCFm
	 yYG4Xiq6PsXgT5knD5jK5jfStKzbZArnEeh2i54aVOdVAj8IBKbTcB2E+d5uOvB0EknY2
	 7OQRfzjInNYH6vekJD4dhf7gCw3/ioGfwcBqbm+N2Gw/cO26VgBjcia1qKviB8d4aPYSf
	 hClpTSsbbUt+jxm+0WPZXcSsiI8aidF9uzt43RAp0AoFW+Wl4IduT0fEBSm//l9KNjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6MXSqsdxjom9ZBQHYiT3xaqix6Nq9LiXGUNtD/Q76ow=;
	b=l4L7JTPOB7oLFNmPCo6KGn/5S3rvXOuVNQvcs52fc2fpnO1Kqjzi0WCS9AI494FyZ7cp
	 f7jDEpiF6YnsjqyGB8xZ/xHORqgnDZzibVIvWkVQ0sIRIFF+64UF4aU9+ZLvoCCMyhfF0
	 U4FRHPqlYNjLPpoc+vYI1NUccQP27rcXPdGg1APnTKGZiP6N1IJ58pY7uCuvmMwHAcV/G
	 qXJwAMoGDQWHK5GsWPzIwV79EJY3vZWraH5WJFsnCtfljEeVrfHIWduQsq1yE2IS7bz9g
	 O6fznuGK64Q1rY+2B2okRjyDb1AaDPIJZ5Dj4ybMPfKL+jW/E1znARAE8nFBjiTyQhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZQ+7pel2;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 572C2606A685
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 23:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 572C2606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZQ+7pel2
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so190895c88.0
        for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 15:39:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797291592; x=1797896392; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6MXSqsdxjom9ZBQHYiT3xaqix6Nq9LiXGUNtD/Q76ow=;
        b=ZQ+7pel2Dsy7DnnREQg2T7TX/r1MzpS10x0lTPIQm2id7wDdJAPVewJ2Eq1GB5HJll
         RPjcKSeF815+OEYHqoyRcqBcVnKW/oQ7hCLIXj807+Gu0vt6RNHRMioUeDJfi74wIIF/
         i08nUu3yjCz9goPCDMLsI2g37Glvy1V4QJ5PqbSVxmT8t6soWU3Hg7acjkxw73ZVODSH
         jzPHcLmCi3LzeZkxCFm7v6IIjnq3ejuB9mmonp0jzN87FqWEQaCzYSCB7p65+AjOCfWf
         cjfzS3ARHOx98zWKRYBg+sMDBsogHZPfZLVSuCFL2wX+/oHTqEj7D6onTo2SF2VPRh+w
         MZSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291592; x=1797896392;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6MXSqsdxjom9ZBQHYiT3xaqix6Nq9LiXGUNtD/Q76ow=;
        b=gaGMUh8jV9y6vICms49L19B3yk0Sy31JXQtgOFqyPWgDuUcjoja7rqCKhYy2HAkQeY
         1Kjrvp2Vc0iQ+Mxsk6mLYEJS4IrEZk8paPGP4c+R4VwZ9TfsS+n0xDO8viDeuvg0Gmvq
         hSWtQcsLykTtqIGKlseYFNO8Z6rydj1+27NbnRX92LhXWqxxl2a1igNARTQPWKpMhKHZ
         ePBa0PIfL1fP5/OYZ6YcDu0aZ0HezHjXug5uV9cyPiWr+nbOT4yU5y65mDHFIG7b1odd
         vcFgu7ETNhv5hRY1MM28DOLDWojwWZqKoB7eI3FxgLUAgsmMzKbKAhdu/kcwXUBYKFzE
         COGg==
X-Forwarded-Encrypted: i=1; AL+hErGZU49Yms345U3ra+NJh4lkQXZ368Vs01RBHl8gBIKD1EqiWE3SMfIBfY/hP0KKsiPpNTLmL09NEP3/Ew==@vger.kernel.org
X-Gm-Message-State: AB4q+uEDPGRVLwQxV+flFfzv7dSqm4gHg+FPeKzClMiMndELnXBJ+s0z
	d7GBFvu09VklslpAzvn+1VprO0K+RmSfMOm81OtcB2JkM8FIPPjqo+zhaQVn6rPE+CTTaDoHJpX
	OEisI4KM=
X-Gm-Gg: AZFdTZdZrOHfcx9u8IRkAl6hss4QMMKn8qseoLlJ8bE4/yjYs9AF4Vuraty0kUVEMA6
	LNw3A+tDElSF7kcvznxP54xgWLgazB3WPP+r4RyTib8K9m1itHVrtZKGlTQ9F5912DlneZTDaMJ
	RUba+Eyb8jpxc0hN78Y7VKXzV5bObajd7SfpPV6unW6biIXdFcF0wkhI/bAA1bcmpKiyQnQd7vl
	rlDyOw10IUG7G6TD7+O7cI/2dhA5DhTP7WfNWxGZnGjJGxLo8J1IRo2Jl/pT5PJgoLhO4ofetzg
	nhCxXlPsgyNM7JnirkWNjBGlUiyvBzwXlJQshk97vcpNtrsJgqHOP6bloaVTLOfPFV4U9NPwslD
	xNvLzsv5o7iwtfaiq6cvA0wWzaMUbVNvwAiq9Q9yofRO5b85egGN2wky8v3MtDv0Hn6Rpo5MWK9
	mur9VL8FFy8ghQKav06bMEuaSrxf7dSj9CxZj0oC0xChnEVSHwJp5vwt9+XsCPJnJGK5713wuWs
	5O5AFFKPSBKxgxmHp1sgq+L2287GfBdHwwWpPRHkOCelofvLdJgLKEO2n3goBm9sOsOlJveKtgc
	K/6RFpn/d4QER6PzWEy2s21QmLOsx8mBYhRxcdos+FlZWH8olNtupyyA5w6M6k/c6bPi9CYuYIH
	k0kXI2KI6MwdCY2G+PeWPvKXs7AwLKrmcXzNlxfQqIeeJlErTmIjCjPWQ2qa1h9y8k4Alhw==
X-Received: by 2002:a05:7300:2d07:b0:387:db0:ed7d with SMTP id 5a478bee46e88-389fc9487bbmr9258184eec.15.1797291592181;
        Mon, 14 Dec 2026 15:39:52 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841be541sm180630c88.10.2026.12.14.15.39.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 15:39:51 -0800 (PST)
Message-ID: <84a64544-6479-420b-8468-a756bd7ba294@kernel.dk>
Date: Mon, 14 Dec 2026 16:39:50 -0700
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
Subject: Re: [PATCH RFC] HID: hidraw: don't block on later segments in readv()
To: Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>, linux-kernel@vger.kernel.org,
 linux-input@vger.kernel.org
References: <1n6n4093-15rn-r4ns-1pn3-653s56o33n45@xreary.bet>
 <a3ab8ee7-8b9a-4145-9acc-9baa804f3990@kernel.dk>
 <34noq418-5os1-oop0-3011-736o56q64r1o@xreary.bet>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <34noq418-5os1-oop0-3011-736o56q64r1o@xreary.bet>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 4:28 PM, Jiri Kosina wrote:
> On Mon, 14 Dec 2026, Jens Axboe wrote:
> 
>>> Since cdda2ee22fa5 ("HID: hidraw: convert read to read_iter"),
>>> hidraw_read() loops over the iovec segments and calls hidraw_read_report()
>>> for each.
>>>
>>> After a segment has been filled, the next call could potentially sleep
>>> waiting for another report, so a blocking readv() with several segments
>>> does not return the data it has already consumed until either more input
>>> arrives, the device is removed or a signal is delivered, which breaks
>>> userspace expectation.
>>
>> I don't think that's new. 
> 
> And I think you are right :)
> 
>> Before the conversion hidraw only had
>> ->read(), so readv() went through do_loop_readv_writev(), which calls
>> ->read() once per segment and only stops early on a short read. Each of
>> those calls is a blocking read that waits for a report, so a readv()
>> with several segments waited for one report per segment then too. The
>> loop in hidraw_read() was added to keep that, it does the same thing
>> do_loop_readv_writev() did.
>>
>> Hence I think this is a change to how readv() on hidraw has always
>> behaved, and not really a fix. Whether you want that change is of course
>> up to you, just listing what I think it does!
> 
> Yup, I agree. This behavior only occured to me when I was taking a second 
> look at the read_iter conversion.

I had a v3 coming with some tweaks - since it looks like you queued up
v2, do you just want those as follow-up fixes? I can send those out.

-- 
Jens Axboe
