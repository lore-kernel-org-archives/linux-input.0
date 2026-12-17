Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519108;
	b=4dnF5cVietiaJwPwS35FTxV2PWpu19I+SZVaF6159f8tFKTO0KpLj+4PFfHliKcL8PYm
	 TVYfd9dff2bqMtFtQXBlJn5xGiILE4oKMOe0oL7/MZHi26v8VGBYrtVK8Ue4q4StzQ59h
	 NwHuHbacK7JdzIz3iJAc2PNjcv1K78US8mtZ6lKPu7hLfbffI9zHjtGFm7MxSzUaGXN8U
	 ElgjUHr2fRMEqhxxj7xMsPrV9r6gmXKsqSOi0dyVNA92rcC0ANkO9OI4eDAz2DI+YGha8
	 cAV9MRRmppTL3pWBCCrkihdpoFnB1P8Oz74pJHc460tzjxEu5nlT0i4wSPGJrjY1oxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519108;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=/YQKDmvoG6CZGnrypKLyl7G27u+OhikRYp/KNG70u/4=;
	b=ls4nEgyq1VlEagvyu8IiQl5IEmGo/j4qlShS6/2bEZ5auAvASkxWs5NZjdfWTg/Q+Azs
	 WNBjGWGmq+gC0VX3vEH7OZf4lssf6BEoumuC0L6hL+G7Qi483cZOXBt6DqbpgYMUEPNLa
	 6h+cSeByNKgIqeYwVcR0EW2gGzBxzl/hrUC2r825g2QZxu1A6nZw35+w5D/h56gYE0jPP
	 7QUVpGmC1t+lCIwdI+MDDZKAdQMZ339/XRLfRRPcZUV3OnO1QTJCRUTNKiQ+wCMAV4nHj
	 58JujlySVWtyd4poHszgffwTnMHzmByM+FF8Y9QedinJGF21m07CTl0rTj1gXrwptAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chJVERMY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E2E0606A31D
	for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 14:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chJVERMY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4333B1F00936;
	Thu, 17 Dec 2026 14:51:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797519107;
	bh=/YQKDmvoG6CZGnrypKLyl7G27u+OhikRYp/KNG70u/4=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=chJVERMYp0HkxzorK+go1liRVTk6LxMLTVndi8AdkGN+8T5keNwqhIs4MSM66uTal
	 FdbWjMya2puNQoPHaQC/NY7L9WjUP9UyplvQsoiXNo+O1pGMaE7TdLKc+5ZY3crok6
	 YQasDHC2Z5RVSA+rnVhYt+9CQJBk9qWksFrz1ejM8PtNSdmaOm1pKIBzxZZHE0/m+G
	 VVrDrIo0gSo2asgUMwpS1p3Y0vUxZCegozPZSiz1nInqoBQ/RofdZHxL/pFHhrhm0I
	 X+zzi6Fzkix6cq0t+trluQfzZduJeXRFvi4AXKhSmUJdYEEYzjKfxXhzNYeo5ac/wi
	 xeX2yoR4rzWkg==
Date: Thu, 17 Dec 2026 15:51:45 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Qianyou Wu <qianywu@gmail.com>
cc: Even Xu <even.xu@intel.com>, Xinpeng Sun <xinpeng.sun@intel.com>, 
    Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org
Subject: Re: [PATCH RESEND] HID: intel-thc-hid: Fix runtime PM usage count
 underflow
In-Reply-To: <20261217-hid-intel-thc-pm-resend-1-1797493497@gmail.com>
Message-ID: <54qs8471-3573-r142-2n2p-861n046q8qq5@xreary.bet>
References: <20261217-hid-intel-thc-pm-resend-1-1797493497@gmail.com>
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

On Thu, 17 Dec 2026, Qianyou Wu via B4 Relay wrote:

> From: Qianyou Wu <qianywu@gmail.com>
> 
> During PCI initialization, pci_pm_init() calls pm_runtime_forbid(),
> which sets runtime_auto = false and increments power.usage_count to 1.
> local_pci_probe() then calls pm_runtime_get_sync(), bringing usage_count
> to 2 before invoking the driver probe routine.
> 
> Both quicki2c_probe() and quickspi_probe() currently call both
> pm_runtime_put_noidle() and pm_runtime_put_autosuspend() at the end of
> probe, decrementing usage_count twice (2 -> 1 -> 0) while runtime_auto
> is still false. When userspace later enables runtime PM by writing
> "auto" to power/control, pm_runtime_allow() decrements usage_count
> again (0 -> -1), triggering:
> 
>   intel_quicki2c 0000:00:10.0: Runtime PM usage count underflow!
> 
> This also leaves usage_count unbalanced against quicki2c_remove() and
> quickspi_remove(), which only call pm_runtime_get_noresume() once.
> 
> Remove the redundant pm_runtime_put_noidle() calls in quicki2c_probe()
> and quickspi_probe(), leaving pm_runtime_put_autosuspend() (which
> already calls pm_runtime_mark_last_busy() and drops the single probe
> reference).
> 
> Fixes: 5f420e8215c6 ("HID: intel-thc-hid: intel-quicki2c: Add PM implementation")
> Fixes: 6912aaf3fd24 ("HID: intel-thc-hid: intel-quickspi: Add PM implementation")
> Cc: stable@vger.kernel.org
> Signed-off-by: Qianyou Wu <qianywu@gmail.com>
> Reviewed-by: Even Xu <even.xu@intel.com>

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

