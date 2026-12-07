Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682404;
	b=njcFBFlbniPCQlDAzMpl0pLEqAc7KWhRrhiL/Xg62TVTAa6Pba1lfndLtBFKxiY2AveI
	 VNMteHDq//nBTRKP200PY0R4p2y8R02ja4QCD9tv/tt6M2abTGzq/xLoiNctnQVQSfI53
	 2iSZVMq7xsUZEY33Oh3YfcpW+AFD440cQog/YSuNf8cau0NB3w59YL/AoFWjlO0SVXFAI
	 hLJzjZSl79ay7O8XnQABE1SxC0Nn1UKYsB+Jjryil62WZ0nSd2Owol1zOWih9Bgy4Eh23
	 wBhfPdAe7ag9Y4fLtxMNS1w3YhmXFlhWULuKwkEisztVLVxDifxNbZimBQJ3MeP6AcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=oiTpyoVBazc4qGZX4xw8VmfADXBwarPDcGWMmJs68gw=;
	b=vzWU9vPcf/nxty29/HNO1uyauqfO/tki1pSoEPdiJV9a14HhgaupS15coS9jqlTC86WB
	 BKqPQkmHjUSvRxBGQ35pla7RSk1TK3yAY95B2m4BlEDZS8aRjKjfhXLpVUCCOBGGbXoHg
	 gwaRfYoCZjZs7EzgQTnYgQMEaxTJkl97YPWiyQnjKnKe3CNY/zE7BHwwVGrLtwnh9iQBY
	 P7eW9No6UP/5S4RG7X5XV2/4fX7lTXMwSRmlQmNCKYYpOS1+sRLigpMpyfF6DCNZvx4FD
	 jjZGLj+wcSsWNwWyTd2PrInmKMtog9FmuL1qPIzzEfGijVtbFdgOgvWLQDOgI0l8IQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OVo5JW9m;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57843606A686
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 22:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57843606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OVo5JW9m
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso1660614c88.1
        for <linux-input@vger.kernel.org>; Mon, 07 Dec 2026 14:26:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796682403; x=1797287203; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oiTpyoVBazc4qGZX4xw8VmfADXBwarPDcGWMmJs68gw=;
        b=OVo5JW9moA1BWKpLn2yzCwbQFky7gS78U4MH0pNs8Dq7PswIVQTPs8Sh6QW0TQ1YEB
         eVkacG3u0CDiPcvU0+ThPkHdWvbgcqQb66ac4iTxx8JZmDYAiZRqDPNMDliQ3mJT401i
         /hcSWPm65dJ7BF8C/KxYLPCqTM7XWB5f/PMBCPtjRtgK2ZTDkE50gNJvTz3dETQY8d/7
         ZED6h+t4Rn1p5s1SM8bA2aadIno8kA4oMxwiGCOy5gJ9NT46Z0bXmJ7jtDHVnVuGHppS
         MFzl/GNG1Bv/swtXD7yeDWtNKso2HvEHYyI/ypIlUcTwNSEhk+p/NLknFLXKR/0nuz9d
         Llzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682403; x=1797287203;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oiTpyoVBazc4qGZX4xw8VmfADXBwarPDcGWMmJs68gw=;
        b=egHjEAWG1XfQudYWPK1bDXQulFznA44aUXp0ZMLIH4DHHHIAwgCX4qB+OBwJZeXw/8
         IIVhrOvicu5efTid9yL/Dbfinres45dZs2GUS9iXFTyUcI6mO7522KQPEUzW4exkFww6
         e6GY8L+gLoQkjTqjgtRQcd4u2ROpGwIO7kLwxf1i8Yr4g0S1fqbZsuwx1/tLvfJQKf8b
         ANmQW2mkNyMB1KGWbWPEQStGRClv8oQCXp+4D2+9/PchoE5MQ578A9YDO/0Bw20cZT3g
         xwtcDNc+0WFVUs+jB6EjFSKPHMEXyUnPDbKFum0x/rgAFhveoItM4+q8RI+h+exBQGPb
         VHfA==
X-Gm-Message-State: APuU4Z+p+IOB/uF80qklYsQIUEjvhlULoK8X6cfXIe1bmj9pgUt3LLTE
	dmB2HEhRay617zQT9HVS1Ybx4g7QcDujoxlpvTRWIFJoBtzxK5MDc+4RRorD0gl9Q8RRgcBWHFB
	hXxXWrao=
X-Gm-Gg: AZFdTZeMA51/hemVzvIDs+5Ejg+tivVyH0CrKjERTigwyrgDhsk7SP5F6d7Nvz4SvTq
	KzR5APjHHYyVM7VQSOADRYWe/0SrXe6VJfWAQZFijFOxfedsU9q4AW+rjuhAtRw+k3YKfK85dUJ
	ucs2bK35p6Sgzkkd3pvjpNvm7Ry33GtMcVsSLJN7R/7HQkcYZmje6HC3cUnx88WWsY44CR4lhVZ
	lIq9JVqaqimZuLqNmRTz18L2ET+ZcPSEWz/XTBvrgHKY37415Y1aZks6yNnq43jDnER3KViGqf9
	rD6D1mSRwRULXsektlkeri9W9r/y9PBKCWMtDUR1fj1XOcdzN/3eJbOEGsbMVAegfsZ0Pcooe+H
	nBo1qsgOJMoZ7Nh2+DdVStdk7R8l/CCOc/ddwwK6M31X4Tn1/S2JNaT8hfkYjm468kSiZNYDm1P
	PD+NH/fxqxF0tLf7zFSYEACxKnl4pgjzX4SeRVmSh5g4G7iKWJmQQV1qQfDDt6itevGAj1mItbN
	syhzT+dL5PRb8kmMQcLap26etsYTMDBh/fejmaX9MYSat7PE9+IcJ2nCSjeYHQK+2Ur28j/uZYc
	3zZSNIMFsWCqNhv4eY6ukZUWyut1kEroOHTDNT12uewN1eaiHPU9OBNxUjG0kb8a3Bo3KoWe9vL
	4yEntHzuNHQmAO1v1NHN5SPRiodsSYH1JJLkwscUhgvJNg5E=
X-Received: by 2002:a05:701b:418a:10b0:1b5:3b6e:e1ed with SMTP id a92af1059eb24-1b5d7107d07mr13394802c88.32.1796682403249;
        Mon, 07 Dec 2026 14:26:43 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm38814286c88.9.2026.12.07.14.26.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:26:42 -0800 (PST)
Message-ID: <2c8644c1-674a-441b-aa03-fa1d8ac03d27@kernel.dk>
Date: Mon, 7 Dec 2026 15:26:40 -0700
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
Subject: Re: [PATCH 1/2] HID: uhid: convert read and write to iter based ops
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
References: <20261207-nowait-hid-v1-0-78bec4a8b6c2@kernel.dk>
 <20261207-nowait-hid-v1-1-78bec4a8b6c2@kernel.dk>
 <sashiko-outbox-255234@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-255234@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 3:04 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Critical] HID: uhid: iter ops break documented multi-event
>   readv()/writev() UAPI
> - [Medium] HID: uhid: uhid_char_read()/write() block on devlock under
>   IOCB_NOWAIT
> - [Medium] HID: uhid: UHID_DESTROY -EAGAIN loops 128 times in io_uring
>   due to EPOLLOUT
> --
> 
> commit 3bfc2d4e43e5babccb3b600552eb2aa43c64ef85
> Author: Jens Axboe <axboe@kernel.dk>
> 
> HID: uhid: convert read and write to iter based ops
> 
> This commit converts uhid's read and write file operations to iter-based
> read_iter and write_iter callbacks, sets FMODE_NOWAIT on open, handles
> IOCB_NOWAIT when waiting for events, and fails UHID_DESTROY with -EAGAIN
> under IOCB_NOWAIT.
> 
>> diff --git a/drivers/hid/uhid.c b/drivers/hid/uhid.c
>> index 37b60c3aaf66a..f152a2ec8ffa1 100644
>> --- a/drivers/hid/uhid.c
>> +++ b/drivers/hid/uhid.c
> 
> [ ... ]
> 
>> @@ -650,6 +652,7 @@ static int uhid_char_open(struct inode *inode, struct file *file)
>>  
>>  	file->private_data = uhid;
>>  	stream_open(inode, file);
>> +	file->f_mode |= FMODE_NOWAIT;
>>  
>>  	return 0;
>>  }
> 
> [Severity: Medium]
> Can uhid_char_read() and uhid_char_write() still block on uhid->devlock
> when IOCB_NOWAIT is set?
> 
> Both call mutex_lock_interruptible(&uhid->devlock) unconditionally.  While
> uhid_dev_destroy() holds that lock across cancel_work_sync() and
> hid_destroy_device(), uhid_hid_stop() queues UHID_STOP and wakes
> uhid->waitq, sending a woken io_uring reader into the contended mutex.

Device teardown isn't something a nowait read or write should sit
behind. I'll make both trylock devlock for IOCB_NOWAIT and return
-EAGAIN if that fails.

> [Severity: Medium]
> Will returning -EAGAIN here make io_uring spin 128 times before falling
> back to io-wq?
> 
> When io_write() gets -EAGAIN, io_queue_async() arms poll via
> io_arm_poll_handler().  uhid_char_poll() unconditionally reports EPOLLOUT
> | EPOLLWRNORM, so polling immediately returns IO_APOLL_READY and requeues
> the write with IOCB_NOWAIT still set.
> 
> This repeats the lock, memset(), userspace copy, and poll cycle
> APOLL_MAX_RETRY (128) times until io_req_alloc_apoll() exhausts retries
> and aborts to io-wq.  Unsupported event types hit the same loop because
> io_write() converts -EOPNOTSUPP to -EAGAIN when IOCB_NOWAIT is set.

That's what happens, yes. It's bounded and the request then goes to
io-wq, where it does the destroy and completes as it should. This is a
once per device operation, and the only other way to end up there is an
event type that uhid doesn't support. I don't think that's worth adding
anything for, nor optimize for. No human review would consider this much
of an issue...

>> @@ -800,8 +809,8 @@ static const struct file_operations uhid_fops = {
>>  	.owner		= THIS_MODULE,
>>  	.open		= uhid_char_open,
>>  	.release	= uhid_char_release,
>> -	.read		= uhid_char_read,
>> -	.write		= uhid_char_write,
>> +	.read_iter	= uhid_char_read,
>> +	.write_iter	= uhid_char_write,
>>  	.poll		= uhid_char_poll,
>>  };
> 
> [Severity: Critical]
> Does switching uhid_fops to read_iter and write_iter break the documented
> multi-event readv()/writev() UAPI?
> 
> Documentation/hid/uhid.rst specifies that readv()/writev() handle multiple
> events in a single syscall, one per iovec.  Previously, vfs_readv() and
> vfs_writev() used do_loop_readv_writev() to invoke uhid_char_read() or
> uhid_char_write() once per iovec.

Good point, that would be a regression. I'll switch the read and write
side to handle one event per segment in v2. Ditto for hidraw in patch 2.

-- 
Jens Axboe
