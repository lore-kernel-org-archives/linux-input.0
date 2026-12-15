Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336447;
	b=ZAAxBbLFS/KIYRXcYrHMt6ZhbaJtnqxhv9axJL4DdDlnABapjCQCwjJizQd+Y+V04lEn
	 u7HvCEPJN3V+/vNy1S+MBYNG+b3El7xqATK9ZiShz+OplX4sQNSQSCAI9/Eu2xGhx6A5h
	 5gpclYTLHIQX+h/8T16vve/vBur7/edl84OcTic9pMKvqHQabxGD3qv6j5iq6rf5h3fA7
	 BOZxuDanlvGyqcdqyvyMWSvAOXA7Kmx7/hxKLoPSiIrLwFnf3fJpfFqZjC6fJUKjiEFQf
	 t0GOSdcLJkEm+aRmzGnnRRp5ZMiaiPRa3rphtovz1s4NY/79p+xlzCcsbgAgnMh9Q3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IfGqqKzy75qfbr0X0ss9p9oC8JTgHW08HCnLx3oI1Fs=;
	b=T3U2+onq58afhp9n1EydWViRWqWQITlSqLGRqnQnXo9tQKECILnEuWKGcjuQy5uI9A8c
	 d87rPVgAxQLjUvvzdwQ8jpOChffHfVK233LOfNnWrpFrPmQ4gtbodbMJ54R9usp6dO4O9
	 zrm64Vwd6eTctumUGl+nuJAkp/evFl9B7jRmzQmXtG9eR3Qt4pLJhHKD4izRGayoxbG0t
	 2/8f23nbVNhqaH0rVMC0W0s3f8c2MebTdUgVgAGtrsKg3xilW48e5adUT0hAMT8GgZxQk
	 RYYipVwMfjwU30YLgsP8tPvkIQydtIa84/l4ZYOEQtG7dPT7+tYvDfE5c76qy7/Kiuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=juxai4V1;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6253606A324
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 12:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6253606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=juxai4V1
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f037bc348dso5253485ad.0
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 04:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797336446; x=1797941246; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IfGqqKzy75qfbr0X0ss9p9oC8JTgHW08HCnLx3oI1Fs=;
        b=juxai4V1NXRiDvUAxt4vZE4mEtgtvZZszhpzOIXtpwixCtKnSY6pKmYjQBGyJ9F83O
         YOUreuApzmmfUed7FRNfb+OifijNOPbSY0/WQJjae7Otu2xmcCQt0xEh2D/5lA1XBlIb
         JSwRHs1AyGJaLCVcxgMTnzvp99Wqh41WGIkJIEdbLUSBfLPVVXBJr6n3PtR7rOEsc7zS
         r4eKwi1sZ3KgHrTw4/cwov5CAmilMXYYS4Cv6Edu8+wfK3PvpXLJcKVoETbDqFdU1jhh
         zS5z7aXMdbVViIYq6dttDhYqBDTDb1UoEeCzahztkmih/OPSQb402cNo6YJfKuoBaEk7
         YFdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336446; x=1797941246;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IfGqqKzy75qfbr0X0ss9p9oC8JTgHW08HCnLx3oI1Fs=;
        b=XrFJb7tFXiJSDI5vcB9G7rJ6ig28A/gSjjqyDrWfU8krR0RMMP+KUgx6WGIkpw5Cpc
         o6+5YgcyqspzQ+HffMsHgRIGtTyZKhFkuaRbn7SEAYrytBSTaFFymPwDmCigZGNrsMZQ
         yDLCvGssPuow5dCLRnCmdB6mvvzDY4KVbkAiZpizBHFvMoFIoDkl1VkPX+X5gsspR8Pv
         yUuGeQPbqoMfJyy2C8vveoTUMfvG/0QR0S27oJsn9oknUoXzr7+6/blEsSPJp73jGJch
         7A6uXhRXRy2I/f7tfmD9zEsb4eHj3euRyJ4qs/RjdRqw0tXaK/WCrQSUwg5mDi/prfEv
         WgcQ==
X-Forwarded-Encrypted: i=1; AL+hErFkKighJUxHu4XS6cAcCKUGc/sxWVkreCxvM+M76mDahoL/9oumhA0WpWcImM/GuoVxZ7zL2v5dVG5j3w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHGp9sWzVXH6mGd/OO1lwOE7IyRbz1ZsdBTJRn5hE85vIyx4IKr
	tO0zZC+2yLRGsoPP4jG+F3ZMU6lRbfKA1inU9SkKRb4UXV12H+I2/E+eBMKakUnvRrk=
X-Gm-Gg: AZFdTZdUthK71l3E+seCHtSnUo7rstaYCOEDYwP4Piv6m1ToeKxGwS8tQ/26b9xONaw
	GulmMhNBb0XKCy7dDdwd1Ia1ns43TZw4QYGx0Fc/aPZlmdnRY5Fw1iEO3aqZjD2k/Bz6tSw4GOM
	8su5NF8Et1YLg7ngFoYNyeEZJ2YnAKw62CHL4d2YphbevNaWShazm1sfIR4PkrOQOj3gNij3ehX
	8fS/3lpWdDnKqv5mz1v/E2Oi4lfVSGOXesQNUWdkYTxRMeGxcV9kRS+Q619mDtfW1wKercRnUQR
	eaGfo0uda/Xq7bMIrlPMJsFsZHzr+z1v9ogcmsXzo914xD+OJbQLu1BqAuRdUwKizTyhylpXjeE
	xOGicmqlfGmaUYswnFR5LMuNiIg67S/Bl0Dd5vusmosYOwgXjrEcczLnDYBhCgWcD+/4EV5MHHx
	bs4XPdVUqr3KRVBiCMWz6pR1qpTdx4e3gB/a5hLXWdtVVRq0KURbfor517GpU2f98HK6cXmUjKs
	75JBMrnXM+W/WPKREeUq593+fBc8o/LSMq+SqpwZOoXQpWW6pqq+pgPZ5XW1eNoGpSiziDs9z84
	EXFeo+Mo9b/Cf4UfnVFNn+pl/WpBiCPNcueKzTOR7RFVjbLEsvnwFgd5OEX7JVsvfBKfmkJGnJI
	K0ZlVD6sXNQkFla7T0QecSzbFBzFJ+ttFfEBt9JEoElKNJ2RG
X-Received: by 2002:a17:903:3245:b0:2f0:4f8d:377a with SMTP id d9443c01a7336-2f504803b67mr19050295ad.34.1797336445941;
        Tue, 15 Dec 2026 04:07:25 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a2d55asm17205835ad.25.2026.12.15.04.07.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:07:25 -0800 (PST)
Message-ID: <e9363a74-b2f0-435f-bf07-0edd9d0f0b0a@kernel.dk>
Date: Tue, 15 Dec 2026 05:07:23 -0700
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
Subject: Re: [PATCH v3 0/6] tty: support IOCB_NOWAIT for reads and writes
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>, Shuah Khan <shuah@kernel.org>,
 Daan De Meyer <daan@amutable.com>, Christian Brauner <brauner@kernel.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 David Heidelberg <david@ixit.cz>, Simon Horman <horms@kernel.org>,
 Willem de Bruijn <willemb@google.com>, linux-bluetooth@vger.kernel.org,
 linux-input@vger.kernel.org, linux-ppp@vger.kernel.org,
 netdev@vger.kernel.org, linux-serial@vger.kernel.org,
 oe-linux-nfc@lists.linux.dev, linux-kselftest@vger.kernel.org
References: <20261214-nowait-tty-v3-0-cdb54db6d94f@kernel.dk>
 <2026121550-glowworm-masculine-b9d5@gregkh>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <2026121550-glowworm-masculine-b9d5@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 3:39 AM, Greg Kroah-Hartman wrote:
> On Mon, Dec 14, 2026 at 04:56:24PM -0700, Jens Axboe wrote:
>> Hi,
>>
>> ttys have no way of being told that a single read or write shouldn't
>> block. IOCB_NOWAIT is never looked at, and the files don't set
>> FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
>> io-wq or issues it inline once poll says the tty is ready, where it can
>> then sleep in io_uring_enter().
>>
>> Patches 1-2 are prep. The line discipline read and write ops get the
>> kiocb rather than the file, and the read op becomes an iov_iter based
>> one, which gets rid of the 64 byte bounce loop and the cookie
>> continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hdlc
>> and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
>> FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() from
>> failing a nowait write with -EINTR because io_uring task work is
>> pending, and patch 6 adds a selftest for the io_uring case.
>>
>> One behavior change to note from patch 2: with VMIN above 64, a
>> non-canonical read no longer returns after the first 64 bytes.
>>
>> Signed-off-by: Jens Axboe <axboe@kernel.dk>
> 
> I've applied these now, thanks!  Let's see if testing has any problems,
> and if you want to address the sashiko comments, feel free to send
> follow-on patches.

Thanks! I'll go over the emails and see if anything warrants a followup
fix, and if so, send that out.

-- 
Jens Axboe
