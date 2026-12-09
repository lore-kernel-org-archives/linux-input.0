Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858286;
	b=g8Yc+RGhE+blIWdDUeKBbye8aJXb3sD4MjLF39UAK9daWcgoFJ5KhcST5aP1H8T7jT+l
	 UNyvLeIQCiRUopmyvjsT/0PvcSoo7m3ysU1OWFTc24UlZF7SG57CcJCEjQLallJS9rgYX
	 zWwPTlXsbSOTCPJO/SiZHA2jEEJbJtkZqZdeI6FJuoQ1Jp8BmgKBxZ/wv7IJrLDRnW5Tp
	 xUnXftkwJ6J+sdLcjQ3gv/LzgWZUMfFl/DLaCQ3cLq/waVgIsDKhH9uGC57z5q902MjBC
	 g3zoCEqFNHWojn+aB5yFGRcFsqwXyrqvVfqow3K6+Wawdxd/100xQDOV5eaze+046mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=mFNRnorMWs3h+sixL3tGUaZU0lmL7oFZZSf8Zx8coSs=;
	b=0TQFza7iAuCLlYcLgCGbGVf3jok6V01Mk3yr15x+AJnYjrJcqCqpLZWNBubhXYecd36q
	 or159MHSr0wmGi68Y3oYLfMovfruoSuYqGpkf4YA/iCA6dYkR4FNZZWBUpI9goz3KwWoQ
	 EJT5mKuS85yB7p7BpCoWUk7V9F24DsMUOMmhAUXvcr0iahgcohp0pjaTogRpbibTnfxXW
	 G4CWgK4FrOt45Rmcm7UUJHJgNLNwZClHqC5iq2gGRktFthTyU8+lNH9q0WRO9SZRmVAap
	 aiukCp4cTa67irMYoska/w1NwkhllixxMfWjikGlAVwvtxVblg97txAye3MlZKyCqHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=xW7DAZAs;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD40D606A323
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 23:18:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD40D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=xW7DAZAs
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5adf7eacdso105499c88.1
        for <linux-input@vger.kernel.org>; Wed, 09 Dec 2026 15:18:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796858285; x=1797463085; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mFNRnorMWs3h+sixL3tGUaZU0lmL7oFZZSf8Zx8coSs=;
        b=xW7DAZAs5BWzXG0W2nUIuUwUCSicX5nU1kIX1yIzBfboce5N71Qv2MoMZCiydydz1z
         9mqqOt+eG7UXvmIRoqsEgyN9MetGjf18M8xdabiuvBuxlHsSU9D0+yNBKZCsp1WJOptR
         D3Sp4gcxoDyKbyRjohNcBqo/s2Eo3jYLDumjTb3CtEzMT40QmjQ2xoMp5MPNqykVIpxm
         JDYIrmLJfrH0sTSPU4zA5621aI3+r6TWyVYwwqqF/Pehx4BiUZyW9ZGRLder9dPqHMlI
         Wk3LfdA9vltIyYtcOeybWGTfjuG9zl3yNsK30jZGLmMgeK0bIBg28OUlG6VehwVIBKJR
         oxcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858285; x=1797463085;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mFNRnorMWs3h+sixL3tGUaZU0lmL7oFZZSf8Zx8coSs=;
        b=EU9Lg96t1dzHLGHjLZKSwuhqHXeR66cOtKZm5JJoLf0fLrKjSWhQIxcqG+j5kxUyi1
         u9fxRxhiYJ+2epsLmw7v86BPTaJ+YjvybdJ+f2TH9JEUOPVX93fKMVlGSt3eMVQMrQUw
         8DtX7uzfqpNOlK/8Gd+3ftA1qd5SFslEN4D45TnmZsEKo7zF6gVvUCO7gXxSLj3ooVbS
         6BX8GufcAsBe7BZi8VXpN0K7mCMjHdxZcyGJR4MlsQh8g9RQD0UOFgDQZnkD0AsViwt5
         R1ZlBHt9Q1TM4IuYbY2/QfTyqkPTevoRK8KFK7vqsoFriW81p9RCz9hDojs8/JtAhDJ8
         AocQ==
X-Gm-Message-State: APuU4Z8vPBSrehL+2JXwXpv8wEnRUMLx+3HBSdVngu5fugRmIeiXlfaQ
	djQd8QfpAwvCKTd5M0o5HdFx3wfSlOZ+jvTmf+RP4XoraDxqTVkPdSRR6RD4jxWfVno=
X-Gm-Gg: AZFdTZdHgqucvZJdEpmO38e8MKDnTvo0ccRpGLAVKdDr/BQmJvIJKXsB9FFwrOKmpW1
	/zve6AerhxHl8QWRHO8uTRq92wSIbSfd5bOGIJBPp26gn/OMMo3uV/BjEuRW+iO2oEL6CduGua7
	xzGnKdltby5P2F4kuF8LWHjyNC5SrUttaWBhxBvyn4un46ehNc7Rg+wTNQJjY45ntOehl0VLQFy
	ICi4DR+eQM8XdtXP8zAU5lsG+88HnAhgvMAxm1LB7BPT2K+wyXv6Ty25az63DroyTnBE+gvQHao
	LJUmatcScYV4fXpaupGLqHBIfQn3qxHTfbG9z24yr+PWEzFjHULWdNhKkdXeilrbPpP1tpF8sV3
	qkIoUwxjetA0F1rGj3Uu4/t2GMEbF1lTPZnnGwfJwTUZHKGwZrJLj+1r1fP/paKBUuRA4yDAdfJ
	bcOZyAQ60ixMsT/bWh4iIHcxhveUFU2COic0WeornNB+qFwJ75WzdiZ2IBIfNZ6ODyjV8drw0lf
	pPcoDeoLy7g37uWnKrkj2NNcNesLJ2OuBVgQUzE4iDCZMSY9zA/sGzCAfBX4KQyYNaUKZ6it/QR
	m9RmfHBMQw6bOPmSC13+RGf56lEVMKfiEvvoGRTjUDJKZtWvHYfVxx0q6DS+DfExDfqTp0hsFbL
	SH1MewtOo4nbaSh8wyQWwd/s3+2Q+V/qBbjK/vAMEqau8G2U=
X-Received: by 2002:a05:7023:e61:20b0:166:b307:5855 with SMTP id a92af1059eb24-1b5fe64fcfamr3715983c88.0.1796858284813;
        Wed, 09 Dec 2026 15:18:04 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a16ccsm12916344c88.2.2026.12.09.15.18.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 15:18:04 -0800 (PST)
Message-ID: <97b5c18a-adc4-4e50-84ae-7766a9cb736e@kernel.dk>
Date: Wed, 9 Dec 2026 16:18:03 -0700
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
Subject: Re: [PATCH v2 1/2] Input: evdev - convert read and write to iter
 based ops
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
References: <20261209-nowait-input-v2-0-a255fbfe60e1@kernel.dk>
 <20261209-nowait-input-v2-1-a255fbfe60e1@kernel.dk>
 <sashiko-outbox-259415@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-259415@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 12:01 PM, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can this return -EAGAIN for a zero-length IOCB_NOWAIT read on a blocking
> evdev fd when no events are queued?

Yep, fixed in the next version. An empty read will then never wait, so
IOCB_NOWAIT doesn't change what it returns.

> [Severity: High]
> As reported by Dmitry Torokhov on v1 [1], can in_compat_syscall() select
> the wrong event layout when io_uring runs evdev_read() or evdev_write()
> asynchronously?

Won't rehash what I already wrote on this topic yesterday with Dmitry,
would help if you kept up with the context...

-- 
Jens Axboe
