Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798176863;
	b=Z8lfQtKl2235c/2+jpoka8kmfHBG5fPr+8Q4ukZRMejewUiiYYGLJVPQeH4REjqUNLfZ
	 DQ4Gjn3HYfaBBk6XB4c/MPJuZEsn4wLHVnBXKHf6rOgDV1QGIwRrzCaxd9w/sDtwj2TbR
	 pVlF4c7R9ua8C+yC2ZrmHroHU8DLmKxMHhwddCxpJ1z28CChRnBMXWzaSWi/nfRSnjbQg
	 +XF6X8ZyUXiRqoRlPzyNmPqzUPVjgZNxfRsly0wuOEpHbCejcbWmJklZ0QX3qGBrVxqzy
	 6lHhqAf2nbn4jgucMjUL16FJfENXYK6DfSWKjrhNlgD1zHeBk2chfrAH7Sp0cD4UjGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798176863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=QMqD1mvOXCrXKOlKvLCMByYmQhUtF39wsbmRc6QxQnY=;
	b=cxpPVCaox66cW7BLrMkXRC5ZVOZl93hkYPTvqj3c1fhMNjNCqyOa3TO8BueDA1tl1gJZ
	 q3laZQfOoXb77a6G7nForLhhGgUUMfDqJdjiX2opzYPpOr4W+kqkCAaOjxJlHwA4kLvD0
	 KQnreUeJ/KZIwMh72VOGalVwHNmNgBfdMp6SfPW2IPN34zHnpJOsfl73RVRxjR+KyGJGG
	 r/3NgOChMvLElLQd23x1AthlknbN+WBu2csLKtATzQrGRmi3M8Ur6Uj5dTJ+htP4QhL8d
	 UBOcyk7xTtY4EIOIJ9A84oluR+pQpQPsMxjyIprCuzMsquH077l60t+VO3x7WcNJdYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xBLJSjLB;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0F19606A31A
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 05:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0F19606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xBLJSjLB
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1aefd1bf74aso3058372c88.1
        for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 21:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798176862; x=1798781662; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QMqD1mvOXCrXKOlKvLCMByYmQhUtF39wsbmRc6QxQnY=;
        b=xBLJSjLBzVY3ujzF+QRTccFaNU0854/Rs+SQmHCgcpYDWHmBRMiFfIxblJrGthK6Cc
         jIaTlG7dwM64FVzi6R+5n0CeuTIOl93aY8YKjWWReE1wK5/5qQ+t76gSDoyQUcEtVRjQ
         8oKuItGi8zfvFwI+KrKGjpNmqpiwgJh1wtF49dhHuNk6Jz0ea1PxQSQ4QXCK5/Ys5OJa
         n9f5L1pabz6FJuec1m3+pIXEMgZ1Jd6PxyduwNR5hWYOPxLwgXYq7W9wl4qegi4Te9wb
         WXebZhaV2FF6GkSkIaXU67Jxyt4Dvb9KBoaGkC3HO/o1YorOyaiqP8jrZT0/QCPD8NhP
         h6BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798176862; x=1798781662;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QMqD1mvOXCrXKOlKvLCMByYmQhUtF39wsbmRc6QxQnY=;
        b=rpODUE4WMeboAGGZSfVLrNZxdC9TVgCwvCBbe+BHtT/U6ZABA1AgSTqBSqGNtGKXhW
         N1E8mGb6+iShhquEsKX9cKubyAA0cxF7EeRuhEM7U8ZOyul/8tpZGlMynthIKsenubWK
         11MITqG3VmHU+1YVmLfLZTQberYr0aBCzabz73tqoPzsznVNG1OU9KpUEG+SEgds8SlO
         8fgVCJufdOVlLiQGZi+Oqdo3HnUtrfhqNIkgj+clZyGGMACklHnGiFFTub3qTNeTPxOU
         2W7iO2OdLpRlpVivIBfUYUaGWvbxh7Tv4skZt7hGBcJ+73HfVsDodXyIH98Dtcy9opNY
         SInQ==
X-Forwarded-Encrypted: i=1; AL+hErGE2KcS1bgXW3XdZ19NOxJ5EDwI6mBdBUVO0mHM/1Ul42tiQ11LzVIrVrp6BdNCiCyAfRmPri3LLZEhbA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF/VGvvnjuXsei8M/XNxN40NUX4JiFE8YYt7YHMzFPphgPWFntv
	wYB+MWUojC48QPyi77Y+uxPPiQLpiw8U/axYISE6R0Jj69vdcM8ZrTBM
X-Gm-Gg: AZFdTZeZcUzGqNioFC3JUBbfmzhzn4rNUphtmuodZfgUuUwvsRsFPYL8G8UvsL66+Uz
	6oEmJxijWV5Q3Da1wR4s2etJAz+CUZ9fBIdPvK6HtPEoGQVoXq5zoP0elhMZbttVgmQ05R3m7FH
	gCbYCc+oLPDcJg5v0pyK8GOFj7B8aENAGejS05k4TlGRn7m2gv0xGAT2Lmczj/dCCHBt7u9KRFu
	ksMy0lHhe/mP2YT2IsbPPcRJ0hZ6/p1QEvZPtvbUo8MksMZFRfOgCjF+KVOo8ArbIYWzgPoO+oB
	A3wEv9tJZL2lesuqUVCGiOAUTUBoucjr8RJYfrX8hMGGXO6CREyHUNQJbQKn2/PrIvz/pYYmAyr
	kNjk0OD77jLNWBbAZVlGKKI/SDY/IjglE7ehVcAIixfDaWGTGWzd7ysSSICw/b5sU3oMGuNxcB0
	1rDW0doA5tDJqztHi9hagLqqZtoYU7pX5GgfYbWwqvzWUS9OKodmIsLuExH75XA4PO+WLEg8Q9x
	wcfmmUwT9DfQjC1QuYO3ZhrLM6W/LHX7CmMcaka0VWIQrr6wuG6iID0EZtlaKw3u+k9ilWVYO2U
	UOgzmPbcF+GiIkN9lQbp/257bfC07Wfnf8OA/Ro7Ba5MqA8suNB/JdUwyWxGvm0onVkF7QUzsbD
	wQPOL/l9VIOHJbQ==
X-Received: by 2002:a05:7023:c9e2:20b0:1c5:f60c:f87d with SMTP id a92af1059eb24-1c8b6996d15mr11785882c88.11.1798176861782;
        Thu, 24 Dec 2026 21:34:21 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:1c59:69ec:849c:eba])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm44982875c88.4.2026.12.24.21.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 21:34:21 -0800 (PST)
Date: Thu, 24 Dec 2026 21:34:20 -0800
Message-ID: <1b6e48b683e74efaa0781a460bfd0a87@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: me@maltehorst.com
Cc: Malte Horst <maltehorst@gmail.com>,
	Yuan Yao <yaoyuan0329os@gmail.com>,
	yaoyuan@linux.alibaba.com,
	Vishnu Sankar <vishnuocv@gmail.com>,
	Vishnu Sankar <vsankar@lenovo.com>,
	linux-input@vger.kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [REGRESSION] 7.3.8: JYT_NDT TrackPoint fails after s2idle resume on ThinkPad T14 Gen 5 AMD
In-Reply-To: <d0686162-ea2e-4bab-ab4e-84dbe389212a@gmail.com>
References: <c5c356b9-456b-40cb-8103-33cef0b31d31@gmail.com> <324b70e749adbbe5ef17c000013d4c89@gmail.com> <d0686162-ea2e-4bab-ab4e-84dbe389212a@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline

Hi Malte,

On Tue, Dec 22, 2026 at 11:49:27PM +0100, Malte Horst wrote:
> Hi,
>
> I reproduced the issue on unpatched openSUSE kernel 7.3.9-1-default with 
> i8042 debugging enabled.
>
> The attached log includes four s2idle cycles. After the third resume, it 
> reports:
>
>    [1514.625058] psmouse serio1: Failed to enable mouse on isa0060/serio1
>
> The preceding f4 command has no acknowledgement in that sequence. After 
> another suspend/resume, the TrackPoint worked again without 
> unbinding/rebinding.
>
> I haven’t tested the proposed patch yet. This capture is from 7.3.9 
> rather than the requested 7.3.8; would it be useful for investigating 
> the same regression? I had difficulties downgrading my systems kernel 
> version, so I would prefer keeping to my current version, if possible.

Yes, 7.3.9 is fine, no need to downgrade to 7.3.8.

The i8042 trace was very helpful. On all four resumes, reading
press-to-select via 0xe2 0x2c in trackpoint_sync() gets ACKed and then
never returns a data byte, hitting the 500 ms timeout every time. Right
after that, cycle 1 loses the ACK for 0xf3 and cycle 3 loses the ACK for
0xf4.

On top of that, __psmouse_reconnect() currently ignores
psmouse_activate() failing and leaves the device in PSMOUSE_CMD_MODE
with timeout resync disabled, so the truncated 2-byte packet on the
first touch after cycle 3 shifts all subsequent packets off by one byte.

Vishnu, do you happen to know if JYT_NDT TrackPoints support
press-to-select at all?

Malte, could you please give the test patch at the bottom a spin on
7.3.9? It drops press-to-select on JYT_NDT and makes
__psmouse_reconnect() fail if psmouse_activate() fails. Let's try it
without psmouse_reset() first to see if stopping the 0xe2 0x2c command
is enough to eliminate the dropped ACKs. If it still fails, please
capture i8042.debug=1 again.

Thanks.

-- 
Dmitry

diff --git a/drivers/input/mouse/psmouse-base.c b/drivers/input/mouse/psmouse-base.c
--- a/drivers/input/mouse/psmouse-base.c
+++ b/drivers/input/mouse/psmouse-base.c
@@ -1703,8 +1703,10 @@ static int __psmouse_reconnect(struct serio *serio, bool fast_reconnect)
 	 * PS/2 devices having SMBus companions should stay disabled
 	 * on PS/2 side, in order to have SMBus part operable.
 	 */
-	if (!psmouse->protocol->smbus_companion)
-		psmouse_activate(psmouse);
+	if (!psmouse->protocol->smbus_companion && psmouse_activate(psmouse)) {
+		psmouse_set_state(psmouse, PSMOUSE_IGNORE);
+		goto out;
+	}
 
 	rc = 0;
 
diff --git a/drivers/input/mouse/trackpoint.c b/drivers/input/mouse/trackpoint.c
--- a/drivers/input/mouse/trackpoint.c
+++ b/drivers/input/mouse/trackpoint.c
@@ -211,7 +211,8 @@ static bool trackpoint_is_attr_available(struct psmouse *psmouse,
 
 	return tp->variant_id == TP_VARIANT_IBM ||
 		attr == &psmouse_attr_sensitivity.dattr.attr ||
-		attr == &psmouse_attr_press_to_select.dattr.attr;
+		(tp->variant_id != TP_VARIANT_JYT_NDT &&
+		 attr == &psmouse_attr_press_to_select.dattr.attr);
 }
 
 static umode_t trackpoint_is_attr_visible(struct kobject *kobj,
