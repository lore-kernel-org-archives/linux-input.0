Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682199;
	b=LfJgle8ElHqMwYcui843lbfwzCyX3YWLJdYyTfKZ+/5rZjPXsNpZUpibGpKvAv0I4LTO
	 3ZCwQfnqC7Eex1fnfDBYEqYhkvoduYW1KFugxgdF+oI4P8XcF4u/ovDSqh/9wVwjRcY9Z
	 5noS3BmaljueLU7PWqIHG7DuO9qsnqRhZHQ1yZCpCr/yt5XbIazvkBFj3Y/2yejAUsaOd
	 X4dqWZMcawPBzrZPa40vOgdUj16uqZhvr+ku6tmOrngoHgTDafFkqfx6V3Yi9OYkNmYOg
	 J8nzxG3l3f0jy++Pa1qxMb8AMEp23D7LYV8Jx9qdLQ5bz9WYoHt3U9HSAqf8SxYsdxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=QT/ly1qZqUl+WlP5NArVIJGVXzXXDfMw+LXBGUT7SM0=;
	b=dEMJuV7qY9pTyx5ONb8Sixu0oIbiyAdBweJ/A2pk6rHu0gy/rzYf8GztVp8DCvzUm/fH
	 OEztvNeKI/sZU3MzEwMnt+/r+TflVzXDtWHKmc75Xyl9IAFTh/WUZj37l5C7sveQyAfOJ
	 /o+UP2ZKrdb2J52WdtHkQr6TSHgABI3y/pfhAGIJM2iZ24yZaB/FcGB6TUyD2z3Uu+ros
	 N/jUsbjc/+CPRGcrvWg4h/KbEWUMOuSMiOTJpj04gnPnBOj+it5VBxD/7Sl8Vh7cms4Vz
	 4kzXe4iDOE3U/wA5GV6TSJfONWo8+ApamtKEj9uKUHqLbZD2nTgpup8UzY5M8mFNO2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=DZMRNlEB;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6796B606A69C
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 22:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6796B606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=DZMRNlEB
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3874cf36e63so5929807eec.0
        for <linux-input@vger.kernel.org>; Mon, 07 Dec 2026 14:23:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796682196; x=1797286996; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QT/ly1qZqUl+WlP5NArVIJGVXzXXDfMw+LXBGUT7SM0=;
        b=DZMRNlEBpIIdkkRMaQ12Ktb9rYUzkCt6l/EnK+4utd+v90ekiVcvIoGQUuP4opq86k
         ENp8xWJ0PsU0rAQizrlpu17TWSpRjml3K6SBeyeneWq2OymVFvl6uI/ZZfEs565gS307
         ZkFL4t/6cNmmLcRQXtLnA8FWWkRTwpIPoQ4Po5yjfsioDBarf1vyI6HY/a4a8xUaBuK+
         4Y/HfrOC9P7mKQPHSDZK8ztpGoOAn1LD0u9w4/d1oEoRFLvuu9/i3bxdAxMlWl1KUOrE
         qXk6dsjk7tW7e96Z6nnJHpdeZjMrHQuFOvjDOlsxST2NXbWqpY3093Rrl6NGRCIonMt1
         +ukQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682196; x=1797286996;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QT/ly1qZqUl+WlP5NArVIJGVXzXXDfMw+LXBGUT7SM0=;
        b=pww2sy8+xYkLfGObpS0usGW3uIKusi38Af5I/1K9punVBWy2wAAmXlUJ0WTm8L3EH0
         ebTnHjlslrW7KRH4LjK6Lj4hHOqAQA2zR/OZ45oXDy16SozavhNYDgzCS0Aiw87/ymTc
         iVXtfVmBfHOHKUSJfpM2wgayv+T+SESJVElu3WxKT/T2fthGXAes/nzr/E50VLRWOna3
         Uh2K73Y/nzVFkXphOFk2tG/lcDTMjdLYbagwEnc1cpEJ8SMIij3ClNK71r5MVcCpxdpm
         G3tKqzhy5QW8bScH7YFTTzLf7lbDbKqS5RSsjLCHHksuig/gJO5Ikylbom6zLiUNZagq
         ZWbA==
X-Gm-Message-State: AB4q+uGbs4OIKXpsvjvBzmhKP+mW5YpNTRi99WdQwr49c4JvUBijkVUA
	cDjiweX0MHmPuRtjlHgYxPQyzqfdwsnojF9O6DhLyhAHPIum0Ei0WW5pDxobaMSZPGpN+tjJEV1
	lp09LTT4=
X-Gm-Gg: AZFdTZcKvNiQR6e6k/Zks3pZixAhHODK7nssiXE2dzIMNBkVPQmLbkKC7OV5S807shE
	/vfPupJSeMJaA6r8/cY1N8nDgzn8L3fEGneEsMymbEoJpLI/7GW2V7QoIvINuwnOmEsnP04YeVM
	Qg+y8fwrv9sJRD0jvOxtAQrHVvKz5jQIc5+kYzXXz0B/b61NsFjEclFhICaDqUFiQ63En1RUee0
	WPEEWWon6qoFPm4zyIPv6uVzqxIOfCTv9QbOPDYxrTW/teVQepUrCUMoEA1JMmFX5Otr41GrNxD
	n6aJvpMSo5vRV4J27dGEoa28DpMQRfJNQqPhSuPHZS7P0mYM8ZSij1MBm9ARPP60DPffj6d442V
	4DTsiwxFu6iToeILRrs0zJ6mWZJFD+u4g+WhoFq1I15qCOJt7wf0ssTRzRSKXIze8M/vX/5YG/I
	sdRbhQFsd/qhq2VUhZM8oCPYH2EbfHolkftwRFk0akyGQMOP4PLqVZhyK1B42kvg90buDxQIfR7
	7JGLsVEMty5ULYDEcaAJTbTggkDfcdGd0qEVGY5Se8CR0jRGA6plb4RqxXVv5INp+OrixYIKF0d
	LiD/zzc/3gK8hMcRjRil69te/utFQwLh54B5BjYo6W5JC0ynhKc1Kqi6+XjrrHgR/iljqD/LfUs
	shkoFS8tgHPRKQuoB7kDRXQ3p4/GGifO1bXm43NrryfEBkLI=
X-Received: by 2002:a05:7301:d80e:20b0:380:f112:3cc9 with SMTP id 5a478bee46e88-387521b9163mr11684303eec.38.1796682196311;
        Mon, 07 Dec 2026 14:23:16 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm43870760eec.15.2026.12.07.14.23.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:23:15 -0800 (PST)
Message-ID: <9fc769f4-fbaa-4400-8c80-47f92dcd7d64@kernel.dk>
Date: Mon, 7 Dec 2026 15:23:15 -0700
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
Subject: Re: [PATCH 1/2] Input: evdev - convert read and write to iter based
 ops
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
References: <20261207-nowait-input-v1-0-1d624ff07b04@kernel.dk>
 <20261207-nowait-input-v1-1-1d624ff07b04@kernel.dk>
 <sashiko-outbox-255223@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-255223@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 2:58 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] input: input_event_{from,to}_iter() use in_compat_syscall() in
>   async io_uring
> - [Medium] input: evdev: evdev_write() blocks on evdev->mutex under
>   IOCB_NOWAIT
> --
> 
> commit e46f64960cefb67d4f0e7e19ea72a7e26d3c5023
> Author: Jens Axboe <axboe@kernel.dk>
> 
> Input: evdev - convert read and write to iter based ops
> 
> This commit adds input_event_from_iter() and input_event_to_iter(), converts
> evdev to read_iter and write_iter with IOCB_NOWAIT handling on read, and sets
> FMODE_NOWAIT in evdev_open().
> 
>> diff --git a/drivers/input/evdev.c b/drivers/input/evdev.c
>> index 8bfaaa45e0b95..74a67f57b916f 100644
>> --- a/drivers/input/evdev.c
>> +++ b/drivers/input/evdev.c
> 
> [ ... ]
> 
>> @@ -486,6 +487,7 @@ static int evdev_open(struct inode *inode, struct file *file)
>>  
>>  	file->private_data = client;
>>  	stream_open(inode, file);
>> +	file->f_mode |= FMODE_NOWAIT;
>>  
>>  	return 0;
>>  
>> @@ -495,11 +497,11 @@ static int evdev_open(struct inode *inode, struct file *file)
>>  	return error;
>>  }
>>  
>> -static ssize_t evdev_write(struct file *file, const char __user *buffer,
>> -			   size_t count, loff_t *ppos)
>> +static ssize_t evdev_write(struct kiocb *iocb, struct iov_iter *from)
>>  {
>> -	struct evdev_client *client = file->private_data;
>> +	struct evdev_client *client = iocb->ki_filp->private_data;
>>  	struct evdev *evdev = client->evdev;
>> +	size_t count = iov_iter_count(from);
>>  	struct input_event event;
>>  	int retval = 0;
> 
> [Severity: Medium]
> Can evdev_write() block on evdev->mutex when called with IOCB_NOWAIT?
> 
> Setting FMODE_NOWAIT lets io_uring invoke evdev_write() inline with
> IOCB_NOWAIT under ctx->uring_lock.  evdev_write() still calls
> mutex_lock_interruptible(&evdev->mutex), which can stall submission when
> evdev->mutex is held across synchronize_rcu() in evdev_ungrab() or ioctls.
> 
> When IOCB_NOWAIT is set, evdev_write() should use mutex_trylock() and return
> -EAGAIN on contention.

Yep indeed, will fix.

>> diff --git a/drivers/input/input-compat.c b/drivers/input/input-compat.c
>> index 8860a07302942..2aefa47d5e935 100644
>> --- a/drivers/input/input-compat.c
>> +++ b/drivers/input/input-compat.c
> 
> [ ... ]
> 
>> @@ -60,6 +61,56 @@ int input_event_to_user(char __user *buffer,
>>  	return 0;
>>  }
>>  
>> +int input_event_from_iter(struct iov_iter *from, struct input_event *event)
>> +{
>> +	if (in_compat_syscall() && !COMPAT_USE_64BIT_TIME) {
> 
> [ ... ]
> 
>> +int input_event_to_iter(struct iov_iter *to, const struct input_event *event)
>> +{
>> +	if (in_compat_syscall() && !COMPAT_USE_64BIT_TIME) {
> 
> [Severity: High]
> Will in_compat_syscall() select the wrong event layout when io_uring runs
> evdev_read() or evdev_write() asynchronously?
> 
> On 64-bit kernels with !COMPAT_USE_64BIT_TIME (such as x86_64 IA32 emulation),
> in_compat_syscall() checks the per-syscall TS_COMPAT flag, which is cleared
> on return to userspace.  When a 32-bit task submits IORING_OP_READ and no
> events are ready, the poll retry runs in task_work with TS_COMPAT cleared.
> 
> input_event_size() and input_event_to_iter() then use the 24-byte native
> struct input_event instead of the 16-byte compat layout.  Valid 16-byte
> buffers fail with -EINVAL, larger compat buffers silently receive 24-byte
> records, and async evdev_write() misparses compat writes the same way.

That looks correct, but it's not new with my change. A 32-bit
task doing io_uring reads or writes on a blocking evdev fd has those
issued from io-wq today, and in_compat_syscall() is never true there
either. So that case already gets the native event layout. Separate
issue. Doesn't mean it should not get fixed, but it's not related to
this change.

-- 
Jens Axboe
