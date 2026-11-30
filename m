Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796017380;
	b=n8OQLWOPFRq6Q0nLpvSHV3l59jUKWcUk3Dx6AHO94Y28cCzNkEsVlt1n/4DCdp4TiiTC
	 9hLZs++O2p8+74FJDYfVUtLGoljTaez8pEVOuNARThMzj0mFs2A4Io78pm4kwv9e6ZX9m
	 2W8t0lJitSf7a55Jmo4CL7k+lupsjrNLxPb/MwgWXhUMt2mOxXj1fImLIK8wgIZbbaqn8
	 ciNudTDkn2RvwJML5tkUR8tDMSCa4FRJGb9qMpfh8nusVtmfE28qD3cF/8dTXyoPNhXYr
	 zeKIDo+wcC3A551VRvOo3ZNB9O2jhD774IC+Q7WBNS3N9DIr5kmGPT81Shwt5FbCuVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796017380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=at04FEIZ5Ye1Dh5P3sHxEaPRFi7viUN7Rlus/BhV6cs=;
	b=y6jOmHqfGOqcKefdIZ8cms12cCnkmo8Yp08Frzr7q8hgXwf36nZB6tPdVqx8rFyvSrZX
	 hOnoFoPNdWDGzifdWfpSf71LCwf2ZK9QpG7K+t76dwcC76PSmP8PF3ii4wfmp/QEq+e+p
	 1+SB0Hf9Wi+kK0UKD17cHI1Y5lkljM8mziZpqJSWPeq267rf6PB6FzbJUQDk4z1PeDdr3
	 taENUBeEz4oTy59gmQUQaD/5v8hfgKd+WnEsuLzEZdHuaNrfbXzc9cJS0OH4Gc/YeVq+h
	 LoRYeUtsiFqxGtwBoGCDXEdUggFoY6pNgejPIEer5uqXzdA0LGLIGEJxJq+s6KUq6Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cm4l4Fm0;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE526606A331
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 05:42:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE526606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cm4l4Fm0
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so4300426a91.2
        for <linux-input@vger.kernel.org>; Sun, 29 Nov 2026 21:42:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796017379; x=1796622179; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=at04FEIZ5Ye1Dh5P3sHxEaPRFi7viUN7Rlus/BhV6cs=;
        b=Cm4l4Fm0ufGL6jCRfxx70h+lHk0P+90jFTMwKiF1lXEijCkU0XDfaNSQ8p36KDp4Aw
         HMnV73Eh45q7zNwvdfek8ajDRvlTAWjlu1BBkUZ5RLW0BQNjcWAGbbX9UHoizC5lt0vb
         lZI78VIV/GO65orPs2+nVLWghWoVpQtW+n+0BzneldD02updpcqMJoFXGPLH1Dv3fN7B
         naJdJP53oL7PU4IEUKlHigkpQwTAdgOg51Q5uh4Xh0/B3eLQFnxoZGqxcg3WhIuXrJqF
         gtONxnfVQlqeLKChMXjj97i8w+1oAZB1T+8v0rLjGn0eRf6d4Q75lbT3+z03ZkQeXUId
         umtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796017379; x=1796622179;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=at04FEIZ5Ye1Dh5P3sHxEaPRFi7viUN7Rlus/BhV6cs=;
        b=RTMQLWlHo0pQY/Ph3mRD6NcVPeExbe8r8gfkS0qumpAxe3bbkPmW0mn98lOLRjWyBg
         4oLdT6OS8VQIBO26N6vAhIYlyrXA91SvOfSxhW4oo/jy5sFK3mrtu7tN199WM4aKtOGj
         sMpyVriodJGXplpcwQP+U3QHLrY+p1iGl2HDjcBhrOba+hIAk3R+rK9jqJsoTphkHE+1
         I5e+D6Ygn6NNXvoHYRRIT5S0CVnqaHenDo1W77tRa4rklAkwehF7pmoqODRIG+8I5CQm
         Gzo1rAb+WrojcM1F0DBEpLEQVWHKJS/ewWLTXb2Yp8VVtpPNF8eWvbkGRCUTA+H8CgxT
         yLBQ==
X-Gm-Message-State: APuU4Z9YNvHUOfz6meCd5VsYj49LcmJgZWL+vcsaZgwnT3OLteaFICjk
	/kwWSmsTUcSug4aHzxJWVAEy9af6nQ5otg7KuCcutgjeeSkrKIFsAe5AqEoVug==
X-Gm-Gg: AZFdTZdFkBvL3Wbvd+FkpX910Nt8IJLhfDyDZer1X5lEN0LqJ1ppNVkfW3hu8jRnobN
	DoBf493bTQsGL2bOYdxDCdH86aMdc0HOoCe/PwbBFnN2EpmmBhMW7b8pAE3P2VBcd0tB9ia/HhK
	12wDlaST78d9ybxiw8h3kXb3UNgd7Rzn9e86lFITjVpV5y0R/3hJSGbRvPMhwze0ArnnVyL0MNo
	u+ETt7Cd39CdagMGjG7FPmHxzZHxINoK2NFo1Z5s1XTegQ+M8da27BY9dIuZaNZPSEA+jqLezpI
	FePtblgiRjGtPMU5CMLAtIGbvIcZO6/4OaW/nCrtUGUnkaxayQi3rHGzDUiGlX/NSc+3TPnHsqP
	PUYp4DH85JUWrdz762wGB/ytkfoRFFjLf3z/3jMos9EfZLSefyzvjq+4alK0TtOVHuesVIFnEup
	lpuTCyq5mB8snQIG3LTRI4DFiZ50JM1zdjpOa8RJkE2J+Pa46vHwpNaTDgLRB9AI10jvYKUA2Z2
	mZwXPbJvOIQVOwVhHMl4McNntDeHnOKs1mnAujPfOkNBm7BmYXK4SkkrA0AlpbWfVkOxM4bf2Pd
	nTMP/LHHNhrFt0VLTnWZzJGYl/Gi05dnfDiiEYdLrTc8dtOZUyg79g3KiCEDAqh1R9i8X8bBNA/
	+5pSvcAgY/idbvq/P
X-Received: by 2002:a17:90b:4a48:b0:3b1:4018:bfdd with SMTP id 98e67ed59e1d1-3b41c7d5cc7mr28301460a91.7.1796017379398;
        Sun, 29 Nov 2026 21:42:59 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:ba7e:5b43:81b2:edf])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d63728sm57059306a91.8.2026.11.29.21.42.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:42:58 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: linux-input@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Vojtech Pavlik <vojtech@ucw.cz>,
	Guanglei Zhu <zhugl3@xiaopeng.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 7/8] Input: adi - use BIT() and GENMASK() for bitmasks and bit checks
Date: Sun, 29 Nov 2026 21:42:44 -0800
Message-ID: <20261130054245.2215181-8-dmitry.torokhov@gmail.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261130054245.2215181-1-dmitry.torokhov@gmail.com>
References: <20261130054245.2215181-1-dmitry.torokhov@gmail.com>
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

Replace raw hexadecimal bitmasks and open-coded bit shifts with BIT()
and GENMASK() helpers for the capability flags, gameport strobe mask,
stream data bit, and pad direction decoding.

No functional changes intended.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/joystick/adi.c | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/drivers/input/joystick/adi.c b/drivers/input/joystick/adi.c
index 6eb8dabda4e5..787af165db2a 100644
--- a/drivers/input/joystick/adi.c
+++ b/drivers/input/joystick/adi.c
@@ -7,6 +7,7 @@
  * Logitech ADI joystick family driver for Linux
  */
 
+#include <linux/bits.h>
 #include <linux/delay.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
@@ -39,8 +40,10 @@ MODULE_LICENSE("GPL");
 #define ADI_MAX_CNAME_LENGTH	16
 #define ADI_MAX_PHYS_LENGTH	64
 
-#define ADI_FLAG_HAT		0x04
-#define ADI_FLAG_10BIT		0x08
+#define ADI_FLAG_HAT		BIT(2)
+#define ADI_FLAG_10BIT		BIT(3)
+#define ADI_DATA_BIT		BIT(5)
+#define ADI_STROBE_MASK		GENMASK(5, 4)
 
 #define ADI_ID_WMED		0x00
 #define ADI_ID_TPD		0x01
@@ -170,13 +173,13 @@ static void adi_read_packet(struct adi_port *port)
 		w = u ^ (v = x = gameport_read(gameport));
 		for (i = 0; i < 2; i++, w >>= 2, x >>= 2) {
 			t[i]--;
-			if ((w & 0x30) && s[i]) {
-				if ((w & 0x30) < 0x30 &&
+			if ((w & ADI_STROBE_MASK) && s[i]) {
+				if ((w & ADI_STROBE_MASK) != ADI_STROBE_MASK &&
 				    adi[i].ret < ADI_MAX_LENGTH - 1 && t[i] > 0) {
 					adi[i].data[++adi[i].ret] = w;
 					t[i] = gameport_time(gameport, ADI_MAX_STROBE);
 				} else t[i] = 0;
-			} else if (!(x & 0x30)) s[i] = 1;
+			} else if (!(x & ADI_STROBE_MASK)) s[i] = 1;
 		}
 	} while (t[0] > 0 || t[1] > 0);
 
@@ -198,7 +201,7 @@ static void adi_move_bits(struct adi_port *port, int length)
 	adi[0].idx = adi[1].idx = 0;
 
 	if (adi[0].ret <= 0 || adi[1].ret <= 0) return;
-	if (adi[0].data[0] & 0x20 || ~adi[1].data[0] & 0x20) return;
+	if (adi[0].data[0] & ADI_DATA_BIT || !(adi[1].data[0] & ADI_DATA_BIT)) return;
 
 	if (length <= 0)
 		goto err_out;
@@ -230,7 +233,7 @@ static inline int adi_get_bits(struct adi *adi, int count)
 	int i;
 	if ((adi->idx += count) > adi->ret) return 0;
 	for (i = 0; i < count; i++)
-		bits |= ((adi->data[adi->idx - i] >> 5) & 1) << i;
+		bits |= !!(adi->data[adi->idx - i] & ADI_DATA_BIT) << i;
 	return bits;
 }
 
@@ -257,8 +260,8 @@ static int adi_decode(struct adi *adi)
 	for (i = 0; i < adi->buttons && i < 63; i++) {
 		if (i == adi->pad) {
 			t = adi_get_bits(adi, 4);
-			input_report_abs(dev, *abs++, ((t >> 2) & 1) - ( t       & 1));
-			input_report_abs(dev, *abs++, ((t >> 1) & 1) - ((t >> 3) & 1));
+			input_report_abs(dev, *abs++, !!(t & BIT(2)) - !!(t & BIT(0)));
+			input_report_abs(dev, *abs++, !!(t & BIT(1)) - !!(t & BIT(3)));
 		}
 		input_report_key(dev, *key++, adi_get_bits(adi, 1));
 	}
-- 
2.56.1.839.g22a8290db9-goog

