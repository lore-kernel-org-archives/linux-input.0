Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008106;
	b=as1V0inJgMTNdy/f0nrDHhnyyelr9tcpBSzUyF7LwOr/ICwOvquOcjfqS2qo+M/t+vzB
	 TI+21lO8B0tr8w+/Z9KBohaTKZmVZF58ISqMRoKanYoXvO3YZ3E5cyO+lE+HweWLGLMR6
	 v/HI2o4NzzSy0FXFjtphiRN3b+/zBX43cBa+vyg3A/RBkhAvA0AI/WkmVlt7lHewXl9YS
	 yaSMyMBmg9LjWytVubYF9JPtJVqD4Yh5rjxyEPpqvoNa3d7wxot/CtbNBi3AdcV+sK6ff
	 e1WHAtwWmTH0ydBsLyUpY/UDGYR+pVm3KMZGSOnuoIZ7kzpyaCb6wHTkxP1ZT3brYhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008106;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=5kBmz7J04J8bfOzUwSFAaDugFYr2r96lQBaKCCfj27U=;
	b=KjpEF7hQMkcpJA2y4SSgQfvhJ4yxG3Ai+Xr2l2idWYja5XttSqv9pLRZATXwvWnWCi4G
	 OErwCnxfvlSP1NohglpensAWuA6KbOZbwyOOLXRB0nyszD9rFM5ugu+paoZx+QFnVaCzi
	 /kpsyGAkzJ3SNFYFYMygySob2UcQ5QadU0QkXk0gAw/GVbnTWAumehPA5BCI1Mlrru+K6
	 /DoXMrVE/LkjWwZU8bxlKVm7PWAQqEHL9P9yf0C5MGlvhPsn1s5JbvN5sHnMP+0Qnp9g+
	 fQ8qEVkv1/aT55MszYM0i6Lp87etd4a4iOAOgRUDvzAhoGeUenQITrbJrIjNRHB5SWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HdJ53s/V";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C22606A31A
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 16:55:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HdJ53s/V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B9831F01562;
	Fri, 11 Dec 2026 16:55:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008106;
	bh=5kBmz7J04J8bfOzUwSFAaDugFYr2r96lQBaKCCfj27U=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=HdJ53s/V8fNOTp+h998v1o5Kz5ENVOoykuHN5t7YL2ULhPajpEfKD5hlTDhWZCh94
	 Qjti+p67FoR3fAF63hz3WEzwvzxkmEGqnfiADJoblRRSiQWLy2HtkINvVnIMZvpXzY
	 MfKit1l0P8hQpvDBXt6CSzNiAZlVBD2Z7eFTIoNkSwE5RtHk/HrkoWREmNZB2D2hGe
	 t1CBO1FlhJbeE9qDhIJxpThlwpxc6UvnNyGr9SYjwif2AfHaUt8u2VedjcP2SkmcEp
	 QeEU12bdDBz6Z8WjPU7f+0POCMiAFTb26qg00KmdhIfuz0SxO8zrfWLgUtbMsV6BPw
	 dpSbRKMZuMp0g==
Date: Fri, 11 Dec 2026 17:55:03 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
cc: linux-input@vger.kernel.org, Benjamin Tissoires <bentiss@kernel.org>
Subject: Re: [PATCH v1 1/1] i2c-hid: Combine depends on DRM || !DRM
In-Reply-To: <20261207092942.3669801-1-andriy.shevchenko@linux.intel.com>
Message-ID: <ns175762-o356-pn3q-o01r-pp6508n1oo44@xreary.bet>
References: <20261207092942.3669801-1-andriy.shevchenko@linux.intel.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Mon, 7 Dec 2026, Andy Shevchenko wrote:

> All of the modules under I2C_HID require the same dependency.
> Combine it under the menu dependency.
> 
> Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

Applied, thanks.

Please don't forget next time to add 'HID: ' prefix to the shortlog.

-- 
Jiri Kosina
SUSE Labs

