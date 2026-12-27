Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798338643;
	b=C8+EtoGGDuBXDE2If73R5yxpNuWcFHl06aNt+TRC9rgwsM5GkuOnjHP05NGC/fOR6RR4
	 7pJk8XrY82cnkH1VxNOvf/kSSSG1ImklpqR9BifgKhCBjqFDwiv8K8lYToPdNlq9yX1oa
	 fZQ3pRLajmdXW4RyjdC9qt6KVo+1m++GpMdTyZgrI+jNYj2FDSuPsRa66U6tYeimF5mnO
	 HMBB9zYvpxwmIakDjwlYxsVbFDfkc+xiugQ0440s2O//lV2iPjc2qgpYW719AvUPwboKX
	 7ls0/NhGJTqUpGlL0n4GImxGP90HfHnTkYzY1UniPbfKXLKUmLEGiLJSQX+sKhbqodQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798338643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=FUHvo8iwluVxAR1T0vi8ZA9VZced4Iqe2kvAREr5qRc=;
	b=WVzv9M0e+6x8bYkaeSeY22j8BuwC9B5Hg1R+XmWUxnF0FAoplcQJ7GflRxAD0j7akETX
	 IQnlkMFvG6ZKfM++tHz8HgrAVgc9KbCo3m/gLjqoJT+kBzdLG6S9dc3gOlGl5j8Kmnpup
	 LlMHuUmPbUwFhymNooBQsaamhYx+pF8CYbDWAhcn4N/hWBANhv4yxEE2nHvCaOSSx+Zs7
	 r5tE7jGTwmWIe7ILhhyFMkZE3xqRscI29/CjqZxHJn4pGHi14TgjuwNny0RqPS54RHi6P
	 NKDK9Aqbvnc9KUs96KUxcUtc3bTaz6eLsJd7dOVb4IC7rgu3NfxKKAm/3991BVnhJ7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Mi3/MuBm";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07BCD606A31F
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 02:30:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07BCD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mi3/MuBm
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3282db206d3so6182154eec.0
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 18:30:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798338642; x=1798943442; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FUHvo8iwluVxAR1T0vi8ZA9VZced4Iqe2kvAREr5qRc=;
        b=Mi3/MuBmDZzuEjRFR/1DjolHW9yUGj24JHz9HWbXe2cpA2SSx6GuImIBULtAJop81c
         g31dGzzfKro0MEt3uK7kO1Uom6oKlwwfaBMKsU8IcYbmk9Nl16NGlxjucLvpvbCYIOrC
         sZPLHsNyEpApt7bE2JDS4+UWVi0XwKqzfUG3F0kUoZA9iZsTAnTZ+1YhsKTnh2r1LCIp
         pYIGrt4CHPbGprxjXRx25QlFviiNwoC8nw4oFMLdWQMm0TBEEBYKJFaVefjKRzsQV35+
         Y1qlcQ6RNQKM+IchJ5ZGhgIyrrhMNG6vvppIH28i3UCec1ER6uuiSSqkPblrnII8cRmZ
         Nomg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798338642; x=1798943442;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FUHvo8iwluVxAR1T0vi8ZA9VZced4Iqe2kvAREr5qRc=;
        b=hRCAGHkFnlFOzH9EHiDIJzfSsU+zBSka8ZHYZC9BnMD8+6dNETDViJArVyY0WljZpQ
         X0/ttEPZaC9kkGWej22pUo9yZNCpXx64Y+Z4BjTrHZHrltVqxdnLRAhUIGWs9dHu/ESY
         p7c6z2l3obGllXb9iiresqgUzpcZH7AbP4XtnU3fXttd08pToEhISvnNnc9pAahQ5/gF
         UYl6Hno3jayjnKpJLwddVA0vubSIR82ssnBAmGkX9XRHqFQ0lRBBOi53MwAKVc3MsTsk
         bzVyy5jXEFLAexxW3Rex1LKuN9wlmKHHkETqaePr/gBGc2qD+9B1bVJcOEubFlvPVpjM
         b3Uw==
X-Gm-Message-State: AB4q+uEkUEDrEhPYrSridCju8w2RmgWoKCeCD0SOmTIrm9HzH8ZQASHl
	R3SeAVxCIDyVEYbrodm13lmojf6cvJSQufsmEjw5jojbGfo+39/AZOwF
X-Gm-Gg: AZFdTZdvufQ0MDW+wPT6GJ+DxVt6LlhrOlTyjdPKEa+D26r/IVT6UJMfTRMW5DHO75A
	5QLg3VCzhdCifhBB764mtdIegLj58SDeACZCT/m8260n4/xi0YrM8pHmprl6aTfzMOVE0IcSMfI
	y3l7lIIS5qHnJad/js+B8wG+dxduxPmmnh6DTVI2gICdu0nCkINQp/aDeFaTOq+B4JwuOZ6GeMP
	m1UeUobHZTxMwwauQfyNuRdE/BdTc0nTMdeHNVTuAQQj8X4eek2XsB2MpEBCIFRGIhWykbBs0P2
	cS8pn/6y1ZP1COwV1DiNWSlV6UxHgEtFGORnVvaVzjMgML2ZdH5cUCRMSHXB6AFSxbuGSunnS0P
	Xqt3z4qejaJ3Z2HflYiyJyQ7YRHKld5uutJiU/1N7ZhJPpv1Aspakvy6yKUHqQa9cMywagLtgyC
	9CHCr8zoI2c70iJYq7vWE64XNCCt1MNIU1/yjKjmYYOnalxDVWEr+FIaxWsQY/zDDLfc8VgiSCL
	IeFYfr1nD9EL0r1k6UhX1PmhHfAL8XUvqu52cW+5osHo+iTC8YYGX3wPeKIkxj20DkB3Z8RwL1P
	7c6UGYoiXm+80T89/wbgs4elsS4CEX4gJn6hIz6YWK1nFL0gDtX/6s5GMGFO+9wdH9PnTwfFxPy
	8iOZgwo2u49QbgE59ja06u2NW6Ducpoqukn5XRw2PC0PZzpThSGkwrOQIhNdNmExsWpAhXMH8J+
	ijM6tjYTYxOr/HsoVBXMFdkKdQe/ZmV/ejVRJLpMPX1jgUO0yHnxl/btIfVyRyM2adIKq6tfUFQ
	o2yD6l2h5ojAGyYlTyLX2lO5lm+mVwi5rCHMD7Ahf5I1W/1ij3jugWxOpXvQxrlIw==
X-Received: by 2002:a05:693c:2281:b0:38a:c470:1ed7 with SMTP id 5a478bee46e88-38b181eb94bmr24706212eec.1.1798338642042;
        Sat, 26 Dec 2026 18:30:42 -0800 (PST)
Received: from desktop-murilo ([177.34.164.82])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm39312375eec.25.2026.12.26.18.30.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 18:30:41 -0800 (PST)
From: Murilo Scolari <murilo.v.scolari@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] Input: xpad - stop output URB on probe error path
Date: Sat, 26 Dec 2026 23:30:30 -0300
Message-ID: <20261227023030.263389-1-murilo.v.scolari@gmail.com>
X-Mailer: git-send-email 2.98.0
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

If xpad_init_input() fails after xpad_led_probe() has run (for instance,
when input_register_device() or xpad_start_input() fails),
xpad_led_probe() and xpad_led_disconnect() may have submitted
xpad->irq_out to configure or turn off the controller LED.

However, the err_deinit_output error path in xpad_probe() jumps directly
to xpad_deinit_output() without calling xpad_stop_output() first, freeing
xpad->irq_out, xpad->odata, and xpad while the output URB can still be in
flight.

Call xpad_stop_output(xpad) before xpad_deinit_output(xpad) in
xpad_probe()'s error path, matching xpad_disconnect().

Fixes: 4220f7db1e42 ("Input: xpad - workaround dead irq_out after suspend/ resume")
Signed-off-by: Murilo Scolari <murilo.v.scolari@gmail.com>
---
 drivers/input/joystick/xpad.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
index 969f6b5..9d16c36 100644
--- a/drivers/input/joystick/xpad.c
+++ b/drivers/input/joystick/xpad.c
@@ -2229,6 +2229,7 @@ static int xpad_probe(struct usb_interface *intf, const struct usb_device_id *id
 	return 0;
 
 err_deinit_output:
+	xpad_stop_output(xpad);
 	xpad_deinit_output(xpad);
 err_free_in_urb:
 	usb_free_urb(xpad->irq_in);
-- 
2.98.0

