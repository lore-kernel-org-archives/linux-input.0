Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703801;
	b=4vbDAszepZ4eKf1IvP7ySmVTDUDEZYD0h2H4+mWHnhmTgVGGF8mtjwkoELQ+NP79bnvT
	 YMpsAVtC4O0jXxRjAiUCqArm+Q6++JlxYUEl9eqeUYXU2/iuxKfbj0s4+axa9H4NU1Nmx
	 E1XrKXCReW/T8voPCx6JVr7RT06urxqBg723yAmGA2iAUATOWxRdZQoMjsHwdTNFn5s3B
	 C9QBrPnIhb39pvQiFb4PQCpTy6pImkR2oaKeJH8HwO7943jPdXr+3KAkpZkaFjZ9k+WwV
	 pdbHFjZu7iCtwmHd4CtwKMF41qeKu1biX9JjjQVK5xQl9G5u1KOqEMbgKo8nFobBj3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=186mciZBVW8lxPBdy43Vm9RtPZIuRreIM1VNjzRd2Wg=;
	b=DfQlhPkWN3qCDXnqMrF6iYXxdRP3z2ggNnbRJVl6gp4WOyXkiRf7XXzC4utGMRFpW015
	 rNBqviJ9KDv6LVILhyXcmFd/S2oyCcRt1q4KUeLAkk33nlzmjLGVDXjvwH5yS+BQ78//T
	 QkhVkYYJFl2UGYVdoUjk96dlTVk+/zplJIvcXDU/rBEBPVVernezQudwRuU1UTOD98HS7
	 bMeR0CyusMX9qc2nv9V4knibW6ksdND+pTbBC4QGpVJcdKisJc56pdARHaFdmJIFuvw9F
	 IydcjDPl2KMDo7MRdtQZaVGcP5RvOG2I20ZzFZ4RzJWnOoJcKCeiaih3dQ22BBH176A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jAZ807oT;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B067606A32F
	for <linux-input@vger.kernel.org>; Tue,  8 Dec 2026 04:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B067606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jAZ807oT
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f9938cso4825485c88.1
        for <linux-input@vger.kernel.org>; Mon, 07 Dec 2026 20:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703800; x=1797308600; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=186mciZBVW8lxPBdy43Vm9RtPZIuRreIM1VNjzRd2Wg=;
        b=jAZ807oTMZ9iMRzKTJcxUfp33QLN2MVdm3iHUTfGrfdGU+AVeCatWyrPe/nfFDYp9H
         1kLeHUU68Tp5kcbwwEe7mNVOh1DmKjwll8g7L2LiyoE9vtPBVGgNsHowDh5OdZiNa1Ro
         yhC3GMugLNcfOfwwzXzJnMdGMXdwSCPzGIylkigs7Q50MS0VghmigIy8AK/Km3YXUbVy
         uuYDSdybYwn9Fa/sBYpLdyhnu2fMswuPFuHQePAcd6kbv79+QA1dhDD2U/3Ma2v2JRgj
         pXKTQesCLZjQHXuWTukIICz3PukP4SARpr41AKCg4xqL2jBzCf1nhooUjO0VhX19bGgG
         mv6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703800; x=1797308600;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=186mciZBVW8lxPBdy43Vm9RtPZIuRreIM1VNjzRd2Wg=;
        b=gykIk2bHC/tT8dXlBWQnyM73nICid0kLdpALb6MEVrZ3UYIi/WDefhHf6vntApCsuY
         z9CieCbK0CHmc1gIdFTRj4Goe0FwQDAIHWc6c1d1uFD0xcOxEJK8mtFYtkaGAlPEtvj+
         Q3182hMe2EG8kqynaDaOGInw4UNKtSrKAxTmKirM7m3O+AW85rq+oEhHZc4i+ADwNVci
         GwVuHbIfOn6w6DxoRXFzC4UPOHLmmcjjnAOAtEgMcblz8Cgbo8NmAAmLt7jHUVsL00+W
         fvj/ckEzDLYxvrhUVkyoOueWBtkQdtJOxT2SyghQH9ExQbC5Ehr1CGOK8szNLrUJnDe5
         /Ipw==
X-Forwarded-Encrypted: i=1; AL+hErF8ryFU9QhaDd/DkEPe2Wsg37w7iV97q1ywb8OXbN83BsfzU9EUmtEuce2j+pZMRoD84LwbKt0OsAquBw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/INvIY44ioPo48CA7GURS0+U+CFBWr6jWMWANXOUUeauCWhJA/
	QJXdUaYrSIfuJetVe4ynkHe03/NYSYwm7JusKL+zNfBsktAHFR88QDvb
X-Gm-Gg: AZFdTZdBGMX2IxVJrOQ6LIoFmhixKQqZelV7eXZhw8oEnDLZy5DcOu3P+EWtP4iBqmw
	YgnGGpNUlV4gwqy5IQaaqwuuFaJGJcwWp08Ikwfo4Umas0VSytpZgxJLzcNkrwxXrp5a4+FerwE
	MenSqkp/9Uk9fzFVn+dxUmgHhPoindbjJxZQdOTXVKuoj97o13oJozg4urrMB4/+rGUuhaIw5nh
	8tfVh8BuLO0hL7EGbPTeFdLxE5dzxIBQXsGQ+Xj3zw+nHUWUcfzZ1bhMbnu4VS8lQoDOpNZfFos
	Gyqumuh5G3ItsbMBizn9F17gJjUo9FHawipc+1a/0u7KE+dSYZsDch0irBSykXoxbFptUQoX7mV
	QIJOnTwa/WxWSsLqXKT6IxCVHNajqgG+5m06Pm9sOc9OMTYkXLxlxY65270EbYZJ6KJ1XhURFkb
	helZXf8isbkel8uW61DXhoEuUGRVRKlSF9kFCYJD8m7zmB5sFH85R2iHN21LFwk2HH7t6pDAfSA
	R5Q6xMQCrO2fMWCUazJZTVXf2Os6bcJ0FDuEC5JJmNq+vf8W4v5WfgycPD5nEhmEOjhyG13dyeh
	Rnt75YOcn1Q2OGvMpj1CmmBOYAJz4AerahnJlGcse5XPuCvfVMzF3/sU/s6JKJwIuIjonw==
X-Received: by 2002:a05:701b:260d:b0:1ac:f84d:4036 with SMTP id a92af1059eb24-1b5d7103779mr9904206c88.9.1796703800220;
        Mon, 07 Dec 2026 20:23:20 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:1c78:e592:4d79:e43d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d646ce0fsm37645346c88.12.2026.12.07.20.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:23:17 -0800 (PST)
Date: Mon, 07 Dec 2026 20:23:16 -0800
Message-ID: <489adbe40aec601c50072a927bb419d3@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: sashiko-reviews@lists.linux.dev,
	linux-input@vger.kernel.org
Subject: Re: [PATCH 1/2] Input: evdev - convert read and write to iter based ops
In-Reply-To: <9fc769f4-fbaa-4400-8c80-47f92dcd7d64@kernel.dk>
References: <20261207-nowait-input-v1-0-1d624ff07b04@kernel.dk> <20261207-nowait-input-v1-1-1d624ff07b04@kernel.dk> <sashiko-outbox-255223@kernel.org> <9fc769f4-fbaa-4400-8c80-47f92dcd7d64@kernel.dk>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Jens,

On Mon, Dec 07, 2026 at 03:23:15PM -0700, Jens Axboe wrote:
> On 12/7/26 2:58 PM, sashiko-bot@kernel.org wrote:
> > [Severity: High]
> > Will in_compat_syscall() select the wrong event layout when io_uring runs
> > evdev_read() or evdev_write() asynchronously?
>
> That looks correct, but it's not new with my change. A 32-bit
> task doing io_uring reads or writes on a blocking evdev fd has those
> issued from io-wq today, and in_compat_syscall() is never true there
> either. So that case already gets the native event layout. Separate
> issue. Doesn't mean it should not get fixed, but it's not related to
> this change.

Before and outside of io_uring, all evdev (and uinput) reads and writes
ran synchronously in the context of a userspace syscall, where
in_compat_syscall() was reliable. It was io_uring that started executing
->read() and ->write() asynchronously outside syscall context without
preserving compat mode.

If evdev is going to be driven from io_uring, whoever added that support
needs to fix compat mode first instead of piling more on top of a broken
path. Note that we can not just record in_compat_syscall() at open()
time, because a 64-bit broker such as logind may open /dev/input/event*
and pass the fd to a 32-bit process.

Thanks.

-- 
Dmitry
