Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738976;
	b=z3B+6zBnySc5u1G7K5e12lLqmolyjxQn1nzFhj4ehXD+FyYDybAAqPHMYymPXBD54nxj
	 nWvQkSYbIz6akhfuyZzhk4Pq3w4EQAhSgGgOSHxcgCEyQg6IvaiGIftAc3yQRRlD3B1Zj
	 4tkWlUJpe8aZHvdBojAKFZxPp7LKakFD1DXna0HFHC9405O+xTrOjsZRsLhFuvqhxZlP+
	 EJwlam5w1u1WBtY+vNvbuyjwH9QpV5L62oTeyaTLAwjHHg2UTRBla8dlCyhx2WuIWWJPb
	 oOjEEuyL4QXr1WgSl9X2QV9KWHdwG12whAwXIa6DpfTgSzmuw19o2GAa25mfAt58O+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ChtwQqqDLQZcCemjZD+FwqhFw39Px2EXiARUBgrOGbw=;
	b=we3wZsaTrDObS32Jishzar1PpfS7JkTceB8f2OVkwK2Yz6d6myyoYhHoKomvvZIqC0x/
	 Bktv5+qwQ54lIbuv+wyWyp/Qs2CYbz+w61QrN9+O5+eMNn8YmzavytgmOstC/fP8QfxLv
	 EzWudBHREI9roeef+u7fEH2nhzlkPC5GG2Jred5Tv9uXxE14klvjCsK/Yg8syDO0LKqGg
	 F2lBxNez5n/1BR0voPJIBuQFCwT9A/ddGSwhM3NQFNHsSb9l6mnf+RTOHribxHulCfjVJ
	 EX0o+iHymOOUi2oiI97uGA3DyjNhLEyuowaWJghQvCUnD5Jlne61WpgyswuZC8SzwSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lnKBEeX8;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAB4B606A333
	for <linux-input@vger.kernel.org>; Tue,  8 Dec 2026 14:09:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAB4B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lnKBEeX8
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38190551625so6239139eec.1
        for <linux-input@vger.kernel.org>; Tue, 08 Dec 2026 06:09:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796738972; x=1797343772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ChtwQqqDLQZcCemjZD+FwqhFw39Px2EXiARUBgrOGbw=;
        b=lnKBEeX87AWxW3zwmgdLCkFkbS1NOoZBHuRYrk1I0d4q2naaQh7sskn25gIBBL19iE
         z8xn7PYR6fZzBsXvw3CbUqlshOAgD04d+V/OiZRozDXKLNxf/DBOjfrtCb+cOor/Nkuo
         o+XCZo+82E32PE14wIDYy9osvVvriwDuhN3vKRsQdB/0fX+Q9XDjzCuYejXUihxxd1a8
         uJ87dJMuxC3z4O5w5JkkrE/3BMotm0q1/BmyqWF2VrzjrKTIbX+OkVgtJkdy9nHeSBsq
         lFRyGv6/6MYZp0KqctsifWwN9yFofU0V9VsAkju4TmNbtYSToSd2bx8Umhtb30RZLQn8
         FYzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738972; x=1797343772;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ChtwQqqDLQZcCemjZD+FwqhFw39Px2EXiARUBgrOGbw=;
        b=HgBmXjNlu8yNI6CSFYkAFu/KRv+v9zLVROHGMQSqzP7cBvxtbkUyk+pV+dkeN0FezZ
         TmnSNBYxbErtDhd0VSpL+Y/NWvf6iXhFBnAytfLjNU+O4qwYjqVmsZnqupB2a6DgOQ6k
         MfsfxB8tJgfpt+Rg/2HekdCHAmcZEI8icFap98lcEb2TmP4hSESvI/Z46HAb3nYQXAay
         omplHju9JUQL5+LwS+eoNsvEm/f8ohOo6hes/XuXTGC12aFTeChRNPs2ouPcDvZI3Lg5
         uEM5nQT63au5T0VrhI/X8gvYiP+s+ZlhjO91xlPAPSWh/U521/vHTK+HhxdRbnB/iuxI
         icwg==
X-Gm-Message-State: AB4q+uG+Ly17FfJwZy2F6LcTXzTgt6e7qEDrxAf4CnYChvG3RlxdBck4
	pYGjWx7OFc//Sm8KHwjAXc7fl+Hbw6vwADen9nzSG8/8Dt/Hs9gDA58waeRM72pO3yU=
X-Gm-Gg: AZFdTZf7+02/02dbnCCn3UEkP7Kq6tcTnDtJ4yZ+kEXZJDsceNCevkyiw3cOIG89Pay
	aCvG4+ISJl6ivIx6IpfarNsEhonP9oOX04hZIwXTIHZdiHb8OYbjtZWfFWrV7RI6WEPkNjXMGHc
	83iZb8GSkqKL6MfukPQGex3bOqEZ6AN1je0VtQxtFjqzS6ScjN7t2+Bk9SCwZu3m18LVv2X/wBp
	APgQrvbCkbylcb7+XxMroIoR74+B7PAeigN2msoZjYpe7CsWSv3o9eVjNI6PD9JFTLsoC4qVLUP
	3+TtyFVXgiqzANcnb7sX7F0GxjA3MCY5NC3E9APJkedD9jNWMyUnPtsECTV+b01mzQym17a2bnU
	FQ5ZilcjCxNBHX66fe7lPTIlbHX795UX/apCjD8JR2pAyCccM0SmOo5vNK+VAY9qpyYxtPdx22U
	uuwd17nhub9lG5Ljkjyvpjy0vP+V5miD0nPawYy2qkvhEKM+oFXqqKEB311HUdmrOcNjRxtxR5P
	HXkoKUoY17kEfOhckB5mFxLqnVIW2CTDlBxrcUNgSUnYS04B/OPTMcxVuWZc+X3WDKnhCB0pJA/
	M+ZGCygsy/p17Kck3N1IFEMnsC6Umj5d1nKvf/LQ9cLUWaJ1mJrURvcLIL422dNdp0OSIEdyblG
	J2qUFuVIqlNYYoc5l3FPOC/pIzsrbxiZPM+ytQZyS7t0gR9OQGKasVJbsIvd4A7lhlhYW
X-Received: by 2002:a05:693c:83da:20b0:386:95e7:8497 with SMTP id 5a478bee46e88-387521cb576mr13347371eec.28.1796738971770;
        Tue, 08 Dec 2026 06:09:31 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752211137sm57213021eec.23.2026.12.08.06.09.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:09:31 -0800 (PST)
Message-ID: <f4b11d03-13c2-4bfa-8a60-17a63030a4b9@kernel.dk>
Date: Tue, 8 Dec 2026 07:09:30 -0700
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
Subject: Re: [PATCH 2/6] tty: turn the line discipline read op into a
 read_iter
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, linux-serial@vger.kernel.org,
 dmitry.torokhov@gmail.com
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
 <20261207-nowait-tty-v1-2-ecbf614149f9@kernel.dk>
 <sashiko-outbox-255840@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-255840@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 11:03 PM, sashiko-bot@kernel.org wrote:
>> @@ -2232,11 +2199,34 @@ static ssize_t n_tty_read(struct tty_struct *tty, struct kiocb *iocb, u8 *kbuf,
>>  	old_tail = ldata->read_tail;
>>  
>>  	add_wait_queue(&tty->read_wait, &wait);
>> -	while (nr) {
>> +	for (;;) {
>> +		if (!nr) {
>> +			size_t n = kb - kbuf, c;
>> +
>> +			if (copied + n == count)
>> +				break;
>> +
>> +			/*
>> +			 * The kernel buffer is full but the read isn't, hand
>> +			 * it over first. atomic_read_lock stays held, so the
>> +			 * read still returns contiguous data.
>> +			 */
>> +			up_read(&tty->termios_rwsem);
>> +			c = copy_to_iter(kbuf, n, to);
>> +			down_read(&tty->termios_rwsem);
>> +			copied += c;
>> +			kb = kbuf;
>> +			if (c != n) {
>> +				retval = -EFAULT;
>> +				break;
>> +			}
>> +			nr = min(count - copied, sizeof(kbuf));
>> +		}
> 
> [Severity: Medium]
> Can a concurrent buffer flush during this unlocked copy_to_iter() cause
> n_tty_read() to block indefinitely after already copying data to userspace?
> 
> Once 64 bytes have been copied to kbuf and handed off to copy_to_iter()
> with tty->termios_rwsem dropped, n_tty_flush_buffer() or isig() (which only
> take exclusive termios_rwsem, not atomic_read_lock) can clear
> ldata->read_buf:
> 
> CPU0                                CPU1
> n_tty_read()
>   down_read(&tty->termios_rwsem)
>   copy_from_read_buf() /* 64B */
>   up_read(&tty->termios_rwsem)
>   copy_to_iter(kbuf, 64, to)
>                                     n_tty_flush_buffer()
>                                       down_write(&tty->termios_rwsem)
>                                       reset_buffer_flags(ldata)
>                                       up_write(&tty->termios_rwsem)
>   down_read(&tty->termios_rwsem)
>   copied += 64
>   !input_available_p(tty, 0)
>   n_tty_wait_for_input()            <-- blocks despite copied >= minimum
> 
> Because the !input_available_p() path does not check whether copied already
> satisfies minimum (or copied > 0 in canonical mode), the reader sleeps in
> n_tty_wait_for_input() while holding atomic_read_lock and ldisc_sem instead
> of returning the bytes already copied.
> 
> In canonical mode, if another line arrives later, it is silently
> concatenated onto the prefix of the flushed line.

Yep looks valid. The cookie continuation held termios_rwsem across those
copies, so a flush couldn't get in between. I'll make the read return
what it has if it finds the input gone after having handed data over,
rather than go and wait for more.


> [Severity: Medium]
> Does this loop introduce a performance regression on streaming reads larger
> than 64 bytes by churning tty->termios_rwsem every 64 bytes and keeping
> wait queued on tty->read_wait?

That's a deliberate tradeoff. The copy can fault, and I'd rather not
have a reader sit in a page fault with termios_rwsem held, as that holds
up anyone that needs it for writing, and with that the input path too.
The first 64 bytes were always copied with the reader on the wait queue,
this just extends that to the rest of the read.

> [Severity: High]
> Will these continue paths bypass n_tty_check_unthrottle(tty) when the read
> finishes on the next iteration?

Yes, also valid. The continuation always ended with a call to
n_tty_check_unthrottle(), and the loop doesn't reach it if the read
filled up while there's more input left. Fixed in v2.

-- 
Jens Axboe
