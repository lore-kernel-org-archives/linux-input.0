Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798322105;
	b=A3FMx3XMezqFtuNdr8blpdtNQGbGOW0uyP8/4eAgyhNC6iEycnei+JEBP9SJbnsfM0bn
	 fYvxSYGy22OWtIMokJBre9v/dF2I7bEefH1+D8la6kCbWrqF+gkKe8aHTkrHNJKi4jb5j
	 Rs2Isw8/N2Pf9DC2n3Szikkcgjfj6Pn2ZE7AeWf9F8HeAHMKDcC77UFqmII+f67TpHT8f
	 mr0E2yPl7TYSHT+QDhyTjZA/0EigIW5+pXo5mCmVucm7hN/DOC1+XVRkJD0phCj+1R8Y4
	 Tn/fpQ3DeLYSnE/5H14tqTyE8ao/pQqqSmXnyVTkgyQ5rBT2HTW+YVI8C6uX1lvXemA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798322105;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-ZohoMailClient;
	bh=OIhwihJ2SfySbdIShL7t7lVHrGcPLAkm16JlPb6SU9U=;
	b=FmQcq1bRzt9z+fa0h+sx0yavfFKm5lQbFGOXWh+ArKur1I5zhK6XIBmNMo/7vofnEwvH
	 Xy1ZF1NMUzCkwZlszAZMqZaLQqsY6j6iUDRywyQuuIcfJiXUAsEX3l6n9HPdzfcaDOEM6
	 hxKmNqYGlse1+Mjx2XTDG7BTrk/faYcuFWqml8lQSGXvVZGyRQcjYOksj5WcYqQ4wHy4k
	 oh35VxSlkDI6i5OMgxK9t8d84eXSR7SUl8R2B0oKBoZP3xEwlUXjEStOCJuuMdLeb0cAt
	 k0XLRqKEyLh/PdoBq6ECM+WJfp+tuhYWMnkH/tBUHd3HUKv9h8cYVdR7Q1mMbFrjbpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=YodVtq0T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com [165.173.180.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6349F606A31A;
	Sat, 26 Dec 2026 21:55:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6349F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=YodVtq0T
ARC-Seal: i=1; a=rsa-sha256; t=1798322089; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=TrjBJI8p7BG8MYnC2ZQgK5zPbya3y5gWTW0eRa6J/LyjLQfTFax619lZB/CTS/0PGjxcE27TLMStd2lq2n5UHkk6lLAtM0CTVkw9KBW2lbEmDH8OR0rdZch4+iJUnNF94D0YU+k3TmSHswlNRAaiuiL505X8IvU29e/OFBuZjeo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798322089; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=OIhwihJ2SfySbdIShL7t7lVHrGcPLAkm16JlPb6SU9U=; 
	b=OuD8mcI1zthsyw5/Lki63blZ0lPWUv3Gd3jpwfk65nsUYBdCcAfWsNfCYMeUZ3BKefx8swaupWbaOMigEQFfktYPHLF1sKFnVdwF319C0j9I+fCvcgsnKcKB94EfJvpNvB913PL+EG1cUAPQEpd67w+h/9vReOQQB3GBuH8VqK0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=YodVtq0TsrURDPYpdkztM5IdY6ggt9A+uU5t7TisHorT5cz/woYMr3gl0KdCU+kJUdICy5ItHGiAfXgSX7vmUqbbDUytZSNHpIu5ESaH4/YIzUjH9ro4cJKY5TiUrlRK/zoIH+tucvHvZyOMm8Jb/E2mNp1LmdamTtI+fbR2yFx0XlH+BlFk0Cq5T7/KO3DoYNktmpxkBC6B+rcQBWAfoXAPKaBaAvw4F4/d4a0MrlvHxGS7maOcwG+acWS52i8ETFf5xvk2ccg3+L4FCRPpUAHA+0/q66SShs/p2RzWT8QYiRhHkw1Jqk78A3VbtTtNL276L3C1Y+jbWSzPyJPFcQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=OIhwihJ2SfySbdIShL7t7lVHrGcPLAkm16JlPb6SU9U=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798322085058200.54032935422504;
	Sat, 26 Dec 2026 13:54:45 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v7 1/3] platform/x86: x86-android-tablets: Isolate
 optional GPIO IRQ clients
From: Rong Zhang <i@rong.moe>
To: Maurizio Casciano <mauriziocasciano7@gmail.com>
Cc: hansg@kernel.org, mpearson-lenovo@squebb.ca, derekjohn.clark@gmail.com, 
 i@rong.moe, linux-input@vger.kernel.org, ilpo.jarvinen@linux.intel.com, 
 dmitry.torokhov@gmail.com, platform-driver-x86@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261224232935.572695-2-mauriziocasciano7@gmail.com>
References: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
 <20261224232935.572695-2-mauriziocasciano7@gmail.com>
Date: Sun, 27 Dec 2026 05:54:38 +0800
Message-Id: <179832207881.25444.16029585355801433909.b4-review@b4>
X-Mailer: b4 0.17-dev-106ec
X-ZohoMailClient: External

Hi Maurizio,

Thanks for working on this.

On Fri, 25 Dec 2026 00:29:33 +0100, Maurizio Casciano wrote:
> A failure to instantiate an additional peripheral currently tears
> down working clients as well. This one-shot platform probe cannot
> retry deferred GPIO dependencies. Let boards mark a GPIO interrupt
> client as optional if its driver sets the IRQ trigger on request.
> Release its GPIO on failure, including failure to map the IRQ,
> and clear the failed slot. Avoid changing the trigger before the
> client is registered.
> 
> The Yoga Book needs this for its headset detector, which depends
> on a GPIO controller unrelated to its existing fuel gauge.
> 
> Sashiko highlighted the failure path. OpenAI Codex assisted
> with implementation, testing and the commit message.

This paragraph should be moved under the `---' below.

> 
> Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
> ---
>  .../platform/x86/x86-android-tablets/core.c   | 32 +++++++++++++++++--
>  .../x86-android-tablets/x86-android-tablets.h |  1 +
>  2 files changed, 30 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/platform/x86/x86-android-tablets/core.c b/drivers/platform/x86/x86-android-tablets/core.c
> index 2c262f117235..3f97499993a1 100644
> --- a/drivers/platform/x86/x86-android-tablets/core.c
> +++ b/drivers/platform/x86/x86-android-tablets/core.c
> @@ -203,13 +203,29 @@ get_i2c_adap_by_pci_parent(const struct x86_i2c_client_info *client_info)
>  }
>  
>  static __init int x86_instantiate_i2c_client(const struct x86_dev_info *dev_info,
> -					     int idx)
> +					     int idx, struct gpio_desc **gpio)
>  {
>  	const struct x86_i2c_client_info *client_info = &dev_info->i2c_client_info[idx];
>  	struct i2c_board_info board_info = client_info->board_info;
>  	struct i2c_adapter *adap;
>  
> -	board_info.irq = x86_acpi_irq_helper_get(&client_info->irq_data);
> +	if (client_info->optional_gpio_irq) {
> +		const struct x86_acpi_irq_data *irq = &client_info->irq_data;
> +		int ret;
> +
> +		if (irq->type != X86_ACPI_IRQ_TYPE_GPIOINT)
> +			return -EINVAL;
> +
> +		/* Leave trigger configuration to the requesting driver. */

So the optional_gpio_irq flag has this side-effect, which is neither
implied by its name nor documented. It could become a trap in the
future.

> +		ret = x86_android_tablet_get_gpiod(irq->chip, irq->index, irq->con_id,
> +						   false, GPIOD_ASIS, gpio);
> +		if (ret)
> +			return ret;
> +
> +		board_info.irq = gpiod_to_irq(*gpio);

I think it's harmless to preserve the error message in
x86_acpi_irq_helper_get(), but replicating the subset of its code drops
it.

This also cannot work with the free_gpio flag in case we need it in the
future.

For scalability, I'd suggest:

- Add a new flag to x86_acpi_irq_data for skipping configuration

- Extend x86_acpi_irq_helper_get() to return gpio and skip
  initialization when the flag is set
- Alternatively, you may also:
  - Extend x86_acpi_irq_helper_get() and rename it
    __x86_acpi_irq_helper_get()
  - Add a new x86_acpi_irq_helper_get() wrapper which keeps the current
    function signature
  - Add a new x86_acpi_gpio_irq_helper_get() wrapper which checks
    irq->type and returns gpio

> +	} else {
> +		board_info.irq = x86_acpi_irq_helper_get(&client_info->irq_data);
> +	}
>  	if (board_info.irq < 0)
>  		return board_info.irq;
>  
> @@ -539,7 +555,17 @@ static __init int x86_android_tablet_probe(struct platform_device *pdev)
>  
>  	i2c_client_count = dev_info->i2c_client_count;
>  	for (i = 0; i < i2c_client_count; i++) {
> -		ret = x86_instantiate_i2c_client(dev_info, i);
> +		struct gpio_desc *gpio = NULL;
> +
> +		ret = x86_instantiate_i2c_client(dev_info, i, &gpio);
> +		if (ret < 0 && dev_info->i2c_client_info[i].optional_gpio_irq) {
> +			dev_warn(&pdev->dev, "skipping optional I2C client %s: %pe\n",
> +				 dev_info->i2c_client_info[i].board_info.type, ERR_PTR(ret));
> +			if (gpio)
> +				devm_gpiod_put(&pdev->dev, gpio);

It's very ugly. A failure inside the callee should finish the cleanup on
its own instead of leaking the job to the caller. Could you move the
devm_gpiod_put() path inside x86_instantiate_i2c_client()?

If you don't want to introduce goto paths, try DEFINE_FREE().

-- 
Thanks,
Rong

