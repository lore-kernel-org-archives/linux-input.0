Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450670;
	b=qkaMkQXRKpi1XVWWocPzuhiyn0Au5EzXjelClTAuxTZLZzZ91sCaAMR3dQpIbSBgsMLu
	 XnOyinslREOZ8hrbj19Ikb4gRsG2hFyJbnHbD9XUMxcrFjHNgN7Sk/2oz7h33RKhTiX0k
	 cJ/zl4qhR9FLkbEQaVL9mR6pXz6x01KIRBq+lsinGMosH8+kxsgMhWFHMX+24M2M0aJvg
	 5u7otrxe0Mu4x4QwuJKFZ5yzfPQ8Gpgf7HVmzoSCp5tTWbbQ2rBc3oC+uBhrijq3Ew1jt
	 M4AdKEHwITn2rxkSNU4sVe+Pm9quxwmzDmRigASw7F9FmOkSG4HaJqM/o/wFHHwrNkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=bDgGfjuS0wvGWYCAIb+BR+L5gXP/8x9kjPbEApywx1M=;
	b=q0lZyuRfi5FlYEADmkFQC7bxBNd1TMwx3WjQxEugrTg0Irclaq81+mrkZ0E7M89+lx9u
	 9REuDw7oHB5nHP4LmzK5PUjZJ1Comq+AVw1M/uezU+9OIQ6lOsjdv+KF+8lLnbiVRJX2A
	 RLW7aQtQFHLSf/mnCxeVM5xUlArT/Hs4MzzC5OCS6Fl7l+oOkCtpxrHqqtGtaEHWu0og0
	 R1WH+D6jcx8/nCfUXG8sOM0uStRnW/xDHRTp0hIY5ZPWjFoCtRX8rCTGLDmcdeViUBCk2
	 IEjyCB28Yh6YA6787cVN/owp5Sw9lYlx1a41Nz9BCt30sctshW03Znt4bgjNJt5layQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QSQJgy9S;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D42B3606A31D
	for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 19:51:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D42B3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QSQJgy9S
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33fb4680717so5873908eec.1
        for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 11:51:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797450669; x=1798055469; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bDgGfjuS0wvGWYCAIb+BR+L5gXP/8x9kjPbEApywx1M=;
        b=QSQJgy9S7qVUjCjzDNwbvi1JiEK5x+pedtN6QZ5B5oU5kyrJiw53m2ueRqxmGOQZUg
         Msqgdrnz9CEFxzpV/r+gG6pBvQeGMSYqJ9QgCueG5miZAheGoq5Y1BL+TUnU/zE4jPB/
         gSdkvpuV6+M7TbtjVI0o3gJXkBcPZuaBQYLduqX+cIa5pStSfn6PYdJFfi61RVi8+EtN
         tAExKHlgDCWmgZI2SYuefLUCBhZlWbisDxJyCB6D1vyWSa4GhyBy3y11GqvHZT9cbL5u
         7U04smQc75u7yRMdTYCo1whBVFqKTN6wdCpLAFIrXvMfjoaJyRH2v6Pk4SP+YfBoAp6f
         i2wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797450669; x=1798055469;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bDgGfjuS0wvGWYCAIb+BR+L5gXP/8x9kjPbEApywx1M=;
        b=l7nefpuGixXEL5HWHQgz5QJhMWnVaqTTXOnseLQXpUPqfN8aaN/6v76c9bHheFXUQ5
         5q1x7bwACZRbm4gkLPcxqPxZeZU2AYpjdzyV5IIziPwmvIfBvmciaox7pJj/UQ4OV1Nc
         kYyBnqreJ4d60mnNUc2Fv7rriVaytYyNZ7+DgsswcMatMSCY4FQE93wt0TgPkTbaLOMg
         uKbB6iYORYFY6hFAO5V7XNMIpHuMLafMntVsV4z+f+5JFrIDEw8+ZKGpT6q5Xe+3vHY4
         1nMoGpjMdv27L0V2U4lgVvdM+C8tOobiLzLIStwrHneNtxQ0LRxOMnFJhJNtIr1UNHLb
         yjMw==
X-Forwarded-Encrypted: i=1; AL+hErGu6CocD3daBid+pI/spCNaCjFoXOkgdvTzv0daMWyqoAH27Fc2Ole/ZWQwM4xbN8bG/eqghTx9Z7d85g==@vger.kernel.org
X-Gm-Message-State: AB4q+uF5SB+Jc30vT3HDMh6m/JnxxvAHlAm5+fn3Aa1g9JmvOgjEBPhr
	L2D7xNvf3w3bv8wWMCdOiCX4pT3M660cMXcuoVNCGgBM8MNtJD403X5i
X-Gm-Gg: AZFdTZdP6/Aavd5mMfeaqRSX7DiyiSe+QgSiigVWrUXG4POl9cOXj3SWL0fpsbTnGty
	9L8XA4s3nnXrp5AWn02WoeN48g6CtuFZVxLVfICsa5Fg19d8r0hGdl5Cop3Z6JKZxX23qIomuSN
	hZJ2vBK9ajbQbCnpAj5RBr80MdWdyb8tDqZDSIqKhgDL152V3AfsV2Sp0VG8euS81eguz1WWksz
	DbH5Sbq/Ylu7FyY8n+H/MpUgGcHLBOVMV8fLYpIL253nr9cPbd+CzShcUca+Rh7NzfZnOIHmPPJ
	A3qk+nfBJt/i8zSCqE4/UHxMxfS8z9NAHPcI5s9ZF+laFHNCX63TtRGgacwJvx5pKaz5x9i8vlv
	lGzx7qTz+qtDlf0qyFlIBeMVesLHPuKWl1DQbvzdUcRP3a5GJveQjIukUl9ynDFkUwaJJfAWQdV
	JM4g1VEnHr9qXuV3SArUWsiDJskTTLjDymkuJrvwY1N1V97JXEU2tDH0WH4JOFStX/isy2pZbvw
	YTxYfVd+HDL3SwbGs5uz9uQxiBVLY3hx/ONvB1B1gWGFXN1QY5NIg4miAoJtwsP4xBieDhj9x30
	xIYRqn1sxAmTinM5msqpO1rJErU4Q+OgFEbawuaAoRwwCY2tu3Vl0MMOnzHW34tve/3u2gA0aqk
	z8L2YIMK/+RNINuvG
X-Received: by 2002:a05:7300:6c84:b0:387:48ee:d9e with SMTP id 5a478bee46e88-38a5760809emr4446776eec.6.1797450668715;
        Wed, 16 Dec 2026 11:51:08 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:aebb:3d9a:cefc:f825])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5e9da03bsm4591234eec.3.2026.12.16.11.51.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:51:08 -0800 (PST)
Date: Wed, 16 Dec 2026 11:51:05 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Shirong Zhao <shxzhaosr@163.com>
Cc: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
	linux-input@vger.kernel.org
Subject: Re: [PATCH v2] input: misc: max7360-rotary: reject a zero step count
Message-ID: <ayLrpvcyi-Y0hlAL@google.com>
References: <20261207082905.18-1-shxzhaosr@163.com>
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
Content-Disposition: inline
In-Reply-To: <20261207082905.18-1-shxzhaosr@163.com>

On Mon, Dec 07, 2026 at 04:29:05PM +0800, Shirong Zhao wrote:
> max7360_rotary->steps is only defaulted when reading the device-tree
> property "rotary-encoder,steps" fails.  An explicit value of 0 makes the
> read succeed while leaving steps 0:
> 
> 	pos += steps % maxval;            // maxval == steps == 0
> 	pos = (pos + maxval) % maxval;
> 
> Both statements then divide by zero, and input_set_abs_params() is also
> called with a range of 0..0, which advertises an empty absolute axis.
> The property describes the number of steps in a full turnaround, so zero
> cannot be a meaningful value.
> 
> Reject an explicit zero and fail the probe instead of silently replacing
> it with the default, so a broken device tree is reported rather than
> papered over.
> 
> Fixes: 229c15e9a69c ("input: misc: Add support for MAX7360 rotary")
> Signed-off-by: Shirong Zhao <shxzhaosr@163.com>

Applied, thank you.

-- 
Dmitry
