Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592908;
	b=frFwdtjpOICxeMVhDz1M2LUzFoyhbPJJwfIBfEUQ4SMp7MUAh/UCQ4+l6I+uTPH2d2mi
	 lrBxfsICgB5nu75szf1KGsbhECoDB1z4vcEHFJnSrj+e0oOSYJWQSFOEfXYyumWnL39pu
	 Qgha8hgvc9lz7HBYFCdu7AoHuXItGwfNdpBS0PT6Luqn07wI4y0aDG+thvu24Ce3CJw+0
	 yLHsgoGRNxhqWPSJSJ7v54bqpIhybt9qekzl9tEEO8O3W6mOvvBa8kvB3quAb7Q+fEXIB
	 GprSmNKr0BXNh4yDRpoYYlmzXdSG8bbhh+vl7m2Br76WPh3SfrArKGcN2JXt3bHjTWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6A4O/rQBwY3Gsz3AWSK7Dxg1nA/6/n2dHkv1tSRCngc=;
	b=2+maJgGEb5Wt0xxXE4bsAcAqdKMcHprpkRyoX3rbDEu9m9bDyFNoqhZ60dQnj05auWLU
	 RKHZNRiOdiTG1YAn0jscpVt3OeHg9TBf0y5TrpT7HoGrqNzEYtySjBtwPKFGrP32HIQcZ
	 zb6jbEDMf0WHjzRhP+Jekml6/emLsoLw89Ne0ENOQWVj3mpeMob3OPP311TDcH55TaQJ2
	 8EuAg3rPaM8mp3aVNpfFmlq0zeYyFLXDvum9abdEyI5nxW0R9PGMxqf/HoMeoQKUKxLGd
	 WfLLISzIcz2hPZDw10rMNGOuL+nhgw49NuxJqwNBWEFPPBuJdGj2fdQzSt0ifiW02Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u65l/3UA";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C718606A32F
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 11:21:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C718606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u65l/3UA
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so4621405e9.0
        for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 03:21:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797592907; x=1798197707; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6A4O/rQBwY3Gsz3AWSK7Dxg1nA/6/n2dHkv1tSRCngc=;
        b=u65l/3UAle+oZLc30atWETfcJLFjUkQ2WooGbKpceDeY6s30D4aCJI/XblluyvqJrT
         J9XBD86l8fo73Y/3SRlLZ3UQ3f1aarmgKRfTme5+KjgxXLKcQIbfWpLwCbe9mej+JRJr
         /g9CMXqvDl2UoCRM0x0fGVVnbGkgiCPWWEdw5PCOrtSOXbDX0KZgZlco6Y8D+OJXKtgA
         05vRKrRvu9ZbIbh/0abr3X2HKBw0ZhvsKjCTrhGTQhr1cILKBK7E/uOTc/gn/0TdLTs/
         TO4/Kh3eGUzxNuV98nbYMrM1yOhT4oyVvJE69kVy4kMEV+PutyS2ovf1avlMTOBDLG90
         Cv0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592907; x=1798197707;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6A4O/rQBwY3Gsz3AWSK7Dxg1nA/6/n2dHkv1tSRCngc=;
        b=Th0CDr7D0KQmr25FZS17M6pdyyim3mi0TTxoAPG0r1F8oEdVsXe+uP2XMBujtzEn0X
         pI29lCbssET8xKIbpTwrbOsxtRGdCqJnqaIQjL63H2aWc5ropQ8zaIQiqKaytlMc3YqB
         5c9E7NKfuNlSylL0Ar8d7WRCqXjNf8Z1fUGNLv1azaxm28CjbPQr6BVdaudyK0MSD7D7
         7PZXXDqrdjPM7CKjWwOFh8fofEdMwNmyBT/ZPu7MkilRPkc8IS2NS2QAXHm6bj6ji9vq
         HRJgsayA+X3MU49Lj8w7A6IJeIwtJOO3CNWeVG9qwZAJK1zNdRz0xlQvqdb/BtVTDZNy
         gUpw==
X-Forwarded-Encrypted: i=1; AL+hErEhdwDkh2aaBzjM6LrjfmiYx/6MqC9XFfkbKro8Vrxcr7oZqHJETKJVqroakeecoJepiNwGOpUZ8rPHJg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEvNXD4nUs4xwZB54IZqpxJaIBJznWKK73v6c3VLI54VKKnSUv2
	2a6cwHszXBPaOCV1mgVBt9oWa58KuwtO5gcCfsZJ3RHXQsiIdz/IaQc3
X-Gm-Gg: AZFdTZdBdxPFkFw55TuxAi5BCr8f/ywUMV47mDMX8a+qQfsZW69LfVBqV18OWcCmlnh
	n8Q5x8Emn0XTyr6Yicr+7rJc+JmnRd0vfNa86u3XYpER8PtO5Wxppz8mjQjC0hdTANcJI4YUdWT
	QD+ApMLbFm2GaWP/I9YOon+rxbBq7+cAB833Ulk+ddR5lWAz2Z+h2yWvd0XkuDNTg2gdpZcMgPm
	cDpiULDJG0eC/++0imc7Qdro9Z3a4zMaByyHpL2T9aYKRDtOhminM06UpsOKF5eHU0cBU3+rv32
	IDycFbi//RWkOF1xfrH97ZxmLduQUWua4iNSEOkKHaeryy6rxh3DdMAL4h81BytM7x8R+Gv0nif
	ZNqpXyghR4juR4CIEAEScR/IAqdfQXh4XF2KRgX3cHQy2d5ek+JNO3us1EwANoggCKNtAnDj8sa
	brfu8Eqq8XwuwA94IKgw0i78b9hMmWv5/qjekCARG0eKdkCLoKXxGbx0FipbsrLNSE77VYWIOj7
	DhiRcXb+MiCsaLuwGXO8AWK0lKuBX78sYxCZS0k1ia7dEZTIk4FOthmamC8m4qoD6+CLSSb9tNg
	Digx1C3oyrc0PV2pvdO+fg8DYn29vSkqCmaFg3MOTrAgdHjA8A==
X-Received: by 2002:a05:600c:4708:b0:4bd:9148:8525 with SMTP id 5b1f17b1804b1-4bd9e0f3413mr89821235e9.6.1797592906569;
        Fri, 18 Dec 2026 03:21:46 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaf37sm282628965e9.11.2026.12.18.03.21.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:21:46 -0800 (PST)
From: Michael Zaidman <michael.zaidman@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Michael Zaidman <michael.zaidman@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Maarten Brock <Maarten.Brock@sttls.nl>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	linux-input@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: Re: [PATCH v5 08/16] HID: ft260: uart: add modem pins control via ioctl
Date: Fri, 18 Dec 2026 13:21:33 +0200
Message-ID: <20261218112138.31569-1-michael.zaidman@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-266077@kernel.org>
References: <sashiko-outbox-266077@kernel.org>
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

Hi Linus, Bartosz,

On Sat, Dec 12, 2026 at 10:18:14PM +0000, sashiko-bot@kernel.org wrote:
> Can ft260_uart_tiocmset() hijack GPIOB (RTS) and GPIOF (DTR) from an active
> gpiolib consumer?
[...]
> Acquiring the modem lines through gpiolib (for example with
> gpiochip_request_own_desc()) would prevent conflicting ownership.

Sashiko reports the same thing on patch 7: CRTSCTS takes GPIOB and
GPIOE from gpiolib without checking if a consumer holds them.

I see two ways to handle this in v6 and would like to know which one
you prefer.

A) Keep the ownership as it is in this series, and only make the
   errors consistent: ft260_gpio_set() and ft260_gpio_direction_set()
   return the same errno for a pin that the UART uses. The real
   arbitration comes with the pin control driver in the MFD rework,
   after this driver is merged, as we discussed before.

B) The UART claims the lines with gpiochip_request_own_desc() while
   it uses them: GPIOB and GPIOE while CRTSCTS is set, GPIOB and
   GPIOF while the tty port is open. A gpiolib consumer then gets
   -EBUSY, and gpioinfo shows the UART as the owner. If a consumer
   already holds a line, CRTSCTS is cleared or TIOCMSET returns
   -EBUSY.

B adds code to patches 7 and 8. Unless you prefer it, v6 goes with A.

Thanks,
Michael
