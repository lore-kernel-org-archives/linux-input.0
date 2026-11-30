Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796071628;
	b=Kcu1u+KaGMFRYntC6npkcjQDK5cq1X03qEkTOk3QEwJwHwy99nssDwQpD+QZH+uNuges
	 Py3qq3Sz2htASQLM2Fgg63dH6GAVblYm3BMbtm/v0Jpf1H0cISN6rLaEkhFMTLBQVxhpZ
	 JTc3ZKkNrBJuGXRXCeyEkxImKgzivyUXwP2Wc5yq4OGmeMqMty7fQjsev7CgXmAesy5s4
	 yZI4KoaGTbkZUueCCfLg4tOnYOZd0COMBhVsgaHqO/r0zxsW2E5pZQN/F1FyL1H/ei4r1
	 td38e/UsmR6AeBixVBCjOWNBbyZnvDcQFkJRAhNKFBfGvUN18LBXvw3yPVPu3k1gN6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5GM2WnqPBDQH/ZObcrSF8KD+tNtucq1OkbnOtDcoEY0=;
	b=44d67Quy11M3XqTWK2V/BxJqQukpwOK4u9Fd7tGEgIg5FgcvdtHbWH6aw7dcNsZk81OL
	 IoRb21O6Z3wW5q0g6tcLxcO52XEj2PgOU+jj+XuxBX42SRSdr5aqUgmagQelzcRzxeaDu
	 YqtF4lbaACBWbTCcniYQnbg/X0A5VMzNubwgswsf2M+0as51GrPI5D8Q/jVEoHhQz+Mtk
	 D05Fd7azgshPeY4kyvtLPUwhAXY8DbybvsSMA3P4PNaOxLiuiDywSMovy6q9Py/fpjSTK
	 3dMOQBDmUK2HbmKGgUIT2aMTVBD3Yca5vHXr5/viKjMgffZ87Ajn5rra/NaTLcc/8ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wOGFHcCx;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D544606A31A
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 20:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D544606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wOGFHcCx
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so113189895e9.3
        for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 12:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796071627; x=1796676427; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5GM2WnqPBDQH/ZObcrSF8KD+tNtucq1OkbnOtDcoEY0=;
        b=wOGFHcCx77EdHBTeRjmNP6hSRKrVayXErZC+RaFWtp8PooqQhKF7bjJG+G7zcCdkej
         0uFICZZqWDtMeuh19yBGf4V/QeeX3ib48iFR7rAM4m1SMaA8hXLG2gliG+AK/TL9D25g
         e48mvo6e/YGAe3Lg48/XL4FWWKR9F5RoGLqLmjq9sNao2XT8J70sMrvBokxcyV5FXl4P
         RirL6RPoaG2La7p3YSWhqdN3G++qenjIhjvcuLgHh4AALIc7pRUd5f0nrBg7FK3UEzg0
         gpWZuINYiNnw3LfDOIPF4IAfpqfm+mzmP8cxiqSaa9Ky4m8IOcmNo2GaAXHOJbg1nRdN
         uP4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796071627; x=1796676427;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5GM2WnqPBDQH/ZObcrSF8KD+tNtucq1OkbnOtDcoEY0=;
        b=JCRVtlkmF26p1Wda3gecBed7cjlEPyoGEC0wHZvLPZd8TxOai1nPgQyQWzfdeD4jUG
         ylb+z2CstuEMEjDLclWL/Dt7ML4umJyelXA0s4oKcqmJWqhxlah30t4I8UcuK1WbUUyv
         LJdMV6PaEhDe0836Dd1cKBt6l6cPKrp0v2zyvHropXoLnNvm4cZ/Q9CbNLoyh9d39Io9
         nWJENFz6JgG72Scxgwwrpf9Ki3bTJKkMLMVzU1j3QRoFcb1sWEibqyijQTYAkyqMwhDF
         ENm14ufkzKtHCTrCTL7Bnkg3goTotet6LCMgZ/gPep6gntDhC6dCVMHqcU6lzaL+WJOY
         4DmQ==
X-Forwarded-Encrypted: i=1; AL+hErESrhGHFwXN1A8wYFnB5vm+o4qst2qoTdqvt1JguCye2qS5A8NqzGN2tfSlv+jMtIVXPv82enPUZlpMWw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/pDq6l9daWZ7jNhniFsEI/g9WPxIHNe2yXdzP8fr4JvsU1qlVt
	HEffzFyiPO61c449tjVB/NJyy03Pf+0i+5ZIQW0As4NmA6cRWQTxn/W5
X-Gm-Gg: AZFdTZca/Tszjt+SaSeolqHbiVw5TEltUkv0t6HFIL7ybuyQMxh6rl0lzem6Luw4A7q
	gDCsbr4vh2hm+uxgCzx+D99t80w4faBHM2c3TO7a0Qcg4I75wjvPmGsksPQCkTf1fCLZzHXjS7g
	RBoMl7cyTUGcf3eBkXLxdhv7+1vACVL9GpuV8lTysgd8leK7vGwK4oIEpGsVw4I/JmxwzjdUFiE
	UZvERUNDSSiBXwFMRMNg1wEGKcTcDLY9yHOtEwVsC3ofIP8Q8xmeSAPtkCnNxjqgZl5QaNhFAoa
	qv6rYVm1RMQCENXcaKt/ZCB3Csx091x9g+rrw2GRwHrKIkoqFnEO82LN2VI/4EFen7gyh2Tm33b
	EKSEvmZNVm1HuP+xV1hTkjF/0gk4MgYEijb5cuzlpXqX91n8Mf/tN1opD2l2Cea3uH5czvHDTvD
	+cTq69EPkuNeKUDtryM74iZSsFbMBSuk8GsqZ9hkyn4+g/FFEGjbSkUWwu/iAPj/vDDwyhCnMf6
	lKylVSSRagSBtKZINhbBBn3wkcEvAgUJVT9HAWTQvQlU7K4fslOwVmm8xMwXWNjY+h+FXtjBT/r
	Onq1yB42siij6gIiCtEFttVMXVevTBNBit8g4mfeA9iJXPyuLw==
X-Received: by 2002:a05:600c:4f0d:b0:4bb:5c97:f4b1 with SMTP id 5b1f17b1804b1-4bb8881941bmr751771175e9.24.1796071626806;
        Mon, 30 Nov 2026 12:47:06 -0800 (PST)
Received: from m2.. ([37.142.159.181])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb884b39b6sm890252395e9.12.2026.11.30.12.47.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 12:47:06 -0800 (PST)
From: Michael Zaidman <michael.zaidman@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: Michael Zaidman <michael.zaidman@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Raman Varabets <kernel-linux-20260610-80b7ab08@raman.v1.sg>,
	Germain Hebert <germain.hebert@ca.abb.com>,
	Christina Quast <contact@christina-quast.de>,
	Rio Liu <rio@r26.me>,
	Bruno Giacomazzi <brunoceg1@gmail.com>,
	linux-input@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 03/16] HID: ft260: add GPIO support
Date: Mon, 30 Nov 2026 22:46:55 +0200
Message-ID: <20261130204656.8744-1-michael.zaidman@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAD++jLm3C1VZU5OSQ8OV03B-L=f=MjMnH5Sr9DF00cZ-jXKuGQ@mail.gmail.com>
References: <CAD++jLm3C1VZU5OSQ8OV03B-L=f=MjMnH5Sr9DF00cZ-jXKuGQ@mail.gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Linus,

On Mon, Nov 30, 2026 at 12:15:36AM +0100, Linus Walleij wrote:
> > +/* Multi-function pin functions */
> > +enum {
> > +       FT260_MFPIN_GPIO                = 0x00,
> > +       FT260_MFPIN_SUSPOUT             = 0x01,
> [...]
>
> This is clearly pin multiplexing, by the textbook.

Yes. These are the values of the FT260 HID reports that select the
function of the pins GPIO2, GPIOA and GPIOG.

> > +FT260_SSTAT_ATTR_SHOW(gpio2_func);
> > +FT260_BYTE_ATTR_STORE(gpio2_func, ft260_set_gpio2_func_report,
> > +                     FT260_SELECT_GPIO2_FUNC, ft260_gpio_en_update);
> > +static DEVICE_ATTR_RW(gpio2_func);
> [...]
>
> Is this a custom sysfs to expose and set pin multiplexing?

Yes, for four files. gpio2_func, gpioa_func and gpiog_func select the
function of these three pins. uart_dcd_ri switches GPIO4 and GPIO5
between GPIO and the UART DCD and RI lines.

The other files in the hunk, i2c_enable, uart_mode, clock_ctl and
clock, are in mainline since v5.13. The patch only adds a callback
argument to their store macro. For i2c_enable and uart_mode, the
callback updates the mask of the GPIO lines.

> I think this hacking needs to stop.
>
> This driver needs to be using proper pin control.
>
> If I was doing this I would spawn a new platform device,
> figure out some transport mechanism and create a new
> combined pin control and GPIO driver in drivers/pinctrl/* for this.

This fits the MFD split that we discussed in the v1 thread, with the
pin control and GPIO driver as one child device. There I wrote that I
would land the current driver first, and do the MFD split as its own
series once this one is in the tree [1]. I keep that plan.

> 1. Do what I did in
>   commit 200e6c6e94fa786e36e4fe33eebf16b822181b99
>   "HID: mcp2221: Add module parameter to enfoce GPIO mode"
>   and control the mode with a module parameters instead
>   of custom sysfs files.

For the FT260 this removes functions that the files have now:

- A parameter like gpio_mode_enforce has one value for all FT260
  chips in the system. The sysfs files set each chip on its own.
- It can only switch a pin to GPIO. The three pins have more
  functions: GPIOA can be TX_ACTIVE or TX_LED, GPIO2 can be
  SUSPOUT_N, SUSPOUT or PWREN_N, and GPIOG can be BCD_DET, RX_LED or
  PWREN_N. To select one of these, the user would have to program
  the eFUSE or an EEPROM with the FTDI tool FT_PROG.

The out-of-tree driver has had the three *_func files since December
2022, and uart_dcd_ri since March 2024.

> 2. Bite the bullet and implement some standardized
>   sysfs ABI for pin control for selected groups and functions
>   of a pin controller from userspace. No custom stuff.
>   This to be done after moving the driver over to
>   drivers/pinctrl.

Documentation/driver-api/pin-control.rst describes no such interface.
For userspace it has only the debugfs file pinmux-select. As you say,
this work comes after the move to drivers/pinctrl, so it belongs to
the MFD series.

For v5 I propose this:

- Patch 3 adds the gpiochip without the four files. The gpiochip uses
  the pin functions that the chip reports at probe.
- The four files move to a separate patch at the end of the series,
  with an entry in Documentation/ABI/testing/. No other patch
  depends on it.

Without that patch the driver loses functions that users of the
out-of-tree driver have today. With the chip defaults, GPIO2, GPIOA
and GPIOG are not GPIO lines, and the driver gives no other way to
make them GPIO lines. For example, in [2] a user writes 0 to
gpio2_func to get GPIO2 as a GPIO line.

Jiri, Benjamin, the separate patch lets you decide on it apart from
the rest of the series. When the MFD series moves the pins to a pin
control driver, the files go to Documentation/ABI/obsolete/.

[1] https://lore.kernel.org/all/20260926183136.25146-1-michael.zaidman@gmail.com/
[2] https://github.com/MichaelZaidman/hid-ft260/issues/9

Thanks,
Michael
