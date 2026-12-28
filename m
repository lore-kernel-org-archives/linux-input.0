Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486191;
	b=2GBbk259vK6SM4klQ379tqD9+l52qV1Vzw2ecaONhYK+YIredfklQ/tWaMpI7lfGA2pq
	 DSFFTsW80s34o93jFpUkhn7FSG5iodKu7HLndu7iaBj4HcSQb3XqDRwDWZb8MV52cy2JW
	 krmHI5l5jBF+nFyF5ntz/lMc1fIa7VspqEntY9vHgu2Bd11qrnOCcSp1tmWX+5hHfmppy
	 DUlVF+SLsotLp+qnh9fPeykwN/CbQQlrHbLcdygmq+OeXkrCcCrwAwLU0lcjn7S6kc4gB
	 e2TaoSh906MXknMrmWHS9kC5vE2UNSWhtdfFi0/Ah6ggGz2yN8SbUY3Ba7/teLNeMXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486191;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=mqGUwIfyc9qCD5VmZ138R9ZHHiXWMinU8219PP+Xsio=;
	b=YKKNFCXBWTv+HT1MFaZqdYejooJoQspeXVow/9fjekb/YgxLLzp0K88SbjGSym7/uA0/
	 IiuCUw3jzsccAIrSwPOgvQ3xZKLDHtA2F89vONEiyvvzxwL/W/4oGxItD2/Uh31dOw8Vg
	 zP5gBUNkhDAR2DOTSh6BrLhDKEtb9o72gl1efAOsY43Dj/w137JAIL7k5UqX/DW62jaki
	 GIHWXWVQRTvm0JVdmhxuV61yMsLlO8tTmhCnKe3YJIJLt8O6Lo75326PgT3tlPIvr0K6o
	 B91rtmtC8d+wkkMD0T068Fg0NaunmhN0HXPiOLpfyXouESRS/NXejqmg8hVpNMjZ12Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=epQs7swh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70715606A31F;
	Mon, 28 Dec 2026 19:29:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=epQs7swh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A2181F000D9;
	Mon, 28 Dec 2026 19:29:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798486191;
	bh=mqGUwIfyc9qCD5VmZ138R9ZHHiXWMinU8219PP+Xsio=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=epQs7swhVvJg9jNmgJl+2E+ML4vP7rlY5OprUtPge8dMofq3vHVKcH2Ae8EiKSmeO
	 aW+1TZFcF9eyJ7Nn0R3jQ8esQB73K+MGmWJBqT7UxXYPDewx8pekXit3IfNkT4By4U
	 /yBP8oLoVncTGU5W6HH1YGchfOQonLxn/qgFtDU/kRPFFxi18eUqy3dConVXJ6+fnh
	 R7nvnP9na5S8d3kc+R0g48MxyYHZ0ULDSfr3SGcbnI5neyxbd/GGbSxyIoSbAODSwC
	 1pGSrhYZWn3jByBD/Lqu2CTnPZ174TwCn9sdfoJWvBxvgfD9PqMqm/EMyCoV2iCPfe
	 B1w3N19zeZH3Q==
Message-ID: <778d53eb-9adb-4fbd-9e9e-b78db39bacbe@kernel.org>
Date: Mon, 28 Dec 2026 20:29:47 +0100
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
Subject: Re: [PATCH v7 1/3] platform/x86: x86-android-tablets: Isolate
 optional GPIO IRQ clients
To: Maurizio Casciano <mauriziocasciano7@gmail.com>
Cc: mpearson-lenovo@squebb.ca, derekjohn.clark@gmail.com, i@rong.moe,
 linux-input@vger.kernel.org, ilpo.jarvinen@linux.intel.com,
 dmitry.torokhov@gmail.com, platform-driver-x86@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
 <20261224232935.572695-2-mauriziocasciano7@gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261224232935.572695-2-mauriziocasciano7@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 25-Dec-26 00:29, Maurizio Casciano wrote:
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
> 
> Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>

As also pointed out by others, this is much to ugly.

But it also is unnecessary. The pins come directly from
drivers/pinctrl/intel/pinctrl-cherryview.c which always should
be builtin. I see that unlike PINCTRL_BAYTRAIL, PINCTRL_CHERRYVIEW
is a tristate, AFAIK all distros already use 'y' for this, since
the ACPI tables on these devices do not handle the pinctrl driver
being a module well.

To really make sure this is never a module you could submit
a patch to make PINCTRL_CHERRYVIEW a bool option.

Likewise X86_ANDROID_TABLETS should always be 'm' and with that
combination the problem this tries to fix simply does not exist.

Note IIRC there is a trick to force a tristate option to be
either 'n' or 'm' so you may also want to submit a patch to do
that.

As for this patch: NACK.

Regards,

Hans



> ---
>  .../platform/x86/x86-android-tablets/core.c   | 32 +++++++++++++++++--
>  .../x86-android-tablets/x86-android-tablets.h |  1 +
>  2 files changed, 30 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/platform/x86/x86-android-tablets/core.c b/drivers/platform/x86/x86-android-tablets/core.c
> index 5cd200489ee2f..9f7dc08de5bed 100644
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
> +		ret = x86_android_tablet_get_gpiod(irq->chip, irq->index, irq->con_id,
> +						   false, GPIOD_ASIS, gpio);
> +		if (ret)
> +			return ret;
> +
> +		board_info.irq = gpiod_to_irq(*gpio);
> +	} else {
> +		board_info.irq = x86_acpi_irq_helper_get(&client_info->irq_data);
> +	}
>  	if (board_info.irq < 0)
>  		return board_info.irq;
>  
> @@ -543,7 +559,17 @@ static __init int x86_android_tablet_probe(struct platform_device *pdev)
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
> +			i2c_clients[i] = NULL;
> +			continue;
> +		}
>  		if (ret < 0) {
>  			x86_android_tablet_remove(pdev);
>  			return ret;
> diff --git a/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h b/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
> index 6e6534f8fa6cb..489ba68da88fa 100644
> --- a/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
> +++ b/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
> @@ -53,6 +53,7 @@ struct x86_i2c_client_info {
>  	struct i2c_board_info board_info;
>  	char *adapter_path;
>  	struct x86_acpi_irq_data irq_data;
> +	bool optional_gpio_irq; /* Client driver sets the IRQ trigger. */
>  };
>  
>  struct x86_spi_dev_info {

