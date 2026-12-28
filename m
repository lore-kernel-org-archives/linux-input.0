Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798470206;
	b=p6mrTJoEfTi4Dcc4DjpJ1Rs7Hi2igGo066dNu2SQF5NobSTj4gGjrzoZl9+6+KPosGpn
	 NTdimeRezLxXMNE5yrlw7apfOO5vUG0Kx81Xlf9ahtMXYJHP2/lfhitUntx7wB7Ot15mA
	 RlJtKV9rt4FQMda3ZFeliYIdEWpWwBVfy+pcJs9acEltQkLTBxK0Ab4Lt3G/Ksqt8iMpE
	 Y1oxbewJ4O5D0+Ua3z+cc4UFtNL+HIfvkgQQajDipS4xOW7OS6uYIdZL7w0OEDjPDHDwQ
	 suGPLRHQB1FTF4PMQrLJb/zSTL++YnARN1vDPBEcQh6pBqei6nHXyYRO/K4OMoutVUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798470206;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=762ARrv0m5mahiLy1U+SPeT3vIoQUGiFUDte40I923s=;
	b=Z2Z8icW0Mbkn/FrAbwptdGLwUk76cS1ivMebuIJjpmydOBzLuR+qGuqp+vDCdqjcghra
	 evgPLj+Ufz0UZAsK8GgcvxcSWvk+x9zrwAK0DpivR5/DMQzBWNK0K02vlv8MFXCfHo26E
	 cKB+S5845Z0JGyMlMTGj4G0ECuWzsKCMoBsj8PDsXhP5E+sjtYDJ4Ppbz5pE4IwIOIGpz
	 i+wkSSwLJPD20fJdHOo9lh4jC8PN0vKrHnxwKebDhBx+8UnJwqP7IwQnCfzIvLzioqQFg
	 nPR3yDJcDmE9bwFYIlGXDv5ycOoErypnnwIDl4PnUbUyKBTXfxvknphq44RsI9dYDMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UW5w837D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7DD4606A31F;
	Mon, 28 Dec 2026 15:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UW5w837D
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798470206;
	b=sP6B6n5Jo5+A1APG/CSwM5Ct4J6Wk8igpSeAc2in1OoZuLej5hUcNvH6Mo6uFuAdlokn
	 m58wiuboniJ/PhUuLxrMRoehUwTdV+hwdOA02CgOBq2XXeUpyAe8dgRMLVga3wNvlT2Hm
	 EmwJjGNwYFkWNOdwbXO1ab6QhwIHCnuWCo6vK3F340Qqql3Dd7zuKus5sZmiyS37d7QGw
	 GBW1opFWKq0DBo2CzLD9XFHKIfT8H8U69LSkC02yRW0PM534/t+WCBXon2nG6mbv5ADup
	 zBxdcmIJC0Ch92k8NbQuOKrvx2+6vbTSh85Pt2G6khK6bdUoCBZmfXl6CPlaJPKrNfg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798470206;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=762ARrv0m5mahiLy1U+SPeT3vIoQUGiFUDte40I923s=;
	b=qCaYCSAok5gugs+NVd2LJvpertGHXnwp/qqbHttrBBZHRoQHm7X5ghcvHrYbAUfHqZ7Z
	 JaVDsjMs4jJUW9USCkSX3aXJXb7AI0sS5hXSvpTAKQpukdsf4NmJvOjkTqpLAf2qnsTLN
	 Re6Dhn+VYPHDGM0fQL0LiGdPqHNmWiye6+y8ZKKyF8xXViK3La0AgXF0ydgMIOjxxvDHj
	 uw/K9i1fCmXvxBwtk33xU1x7oajW6jtm4QOvUWZwBG5mWQCNmI1wfz7dX1nvRxmU5baYv
	 L5GsqFUkI++1pHBdutDW74N8YM8O4UQifHnBq6Oo+wwGwyOROKpSCkWj0plTnrkwgvA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E18181F000DA;
	Mon, 28 Dec 2026 15:03:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798470206;
	bh=762ARrv0m5mahiLy1U+SPeT3vIoQUGiFUDte40I923s=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=UW5w837DhQ5hJzQ6SRdTuF6fics5IYxPw1JAkr8BIqT1XGzVoWhtRSPyhR08KVWMx
	 6qjJ7WHTSENsXKItMQI9BlXHwVIkiASTSVVOpGxC/BnXsPebAI8dbWjYXocd6TuleU
	 bGJNsM8HfwrbGnolGZJ11diiXGzhxWAksXDISJvfqZmVK7Wiq/Qrc9E5peEYJF4Plb
	 d7hv9otoUavtsgPnhjizFTAMY1YLqDI+5GnQqzQdvpblojDk4VMl+MO1+U7wPW7VpW
	 1BL4lifzMUYiI0lEy0Aim2ZScW+2auNcjH/EY5a85LgVCnDtuOALI2mnx2MFtl6+cR
	 tumrrGKDYZmjg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3F27D58396;
	Mon, 28 Dec 2026 15:03:25 +0000 (UTC)
From: Tom Fitzhenry via B4 Relay <devnull+tom.tom-fitzhenry.me.uk@kernel.org>
Date: Tue, 29 Dec 2026 01:58:36 +1100
Subject: [PATCH] Input: adc-joystick - invert using axis code, not channel
 index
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
Message-Id: <20261229-adc-joystick-invert-v1-1-4c5d87556c34@tom-fitzhenry.me.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrDuQBBT1KtKFTsZ2FGLJRGkR7
 26sy7f4fwflKKzQFjtE3kRlCRn2UQC9+/BiFJ8NzrjKOldj7wmn5adJaEYJG8eE1jOZemjKpjK
 Qy0/kUb7/a/e8reswMaVrBcdxAslEwTR3AAAA
X-Change-ID: 20261228-adc-joystick-invert-1dec08b95960
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Artur Rojek <contact@artur-rojek.eu>, 
 Chris Morgan <macromorgan@hotmail.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Tom Fitzhenry <tom@tom-fitzhenry.me.uk>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openssh-sha256; t=1798470190; l=1757;
 i=tom@tom-fitzhenry.me.uk; h=from:subject:message-id;
 bh=YLn+gUED5rToNKEogJ9Nb9a6fzG1RKjVkeWek7tp2sQ=;
 b=U1NIU0lHAAAAAQAAAEoAAAAac2stc3NoLWVkMjU1MTlAb3BlbnNzaC5jb20AAAAgDXehCuTKA
 LHgb0dV4iN0i0u2llSZLYgKMx+YPQY94aMAAAAEc3NoOgAAAAZwYXRhdHQAAAAAAAAABnNoYTUx
 MgAAAGcAAAAac2stc3NoLWVkMjU1MTlAb3BlbnNzaC5jb20AAABAcleZ40gaX+80DWrV0W5qPYK
 +w+qXIGWot2+bXkRmStqM+XhBKNl8upyYkLLrERdGNysLpfQxcZnksn9xpt/tDgEAAPMF
X-Developer-Key: i=tom@tom-fitzhenry.me.uk; a=openssh;
 fpr=SHA256:iW7ZhkItpYkdkVqq2vhEns5lEAcinyFe0f7Wyyt9NdA
X-Endpoint-Received: by B4 Relay for tom@tom-fitzhenry.me.uk/default with
 auth_id=2025
X-Original-From: Tom Fitzhenry <tom@tom-fitzhenry.me.uk>
Reply-To: tom@tom-fitzhenry.me.uk
Content-Transfer-Encoding: 7bit

From: Tom Fitzhenry <tom@tom-fitzhenry.me.uk>

adc_joystick_poll() and adc_joystick_handle() pass the channel index i
to adc_joystick_invert(), which looks up min/max via
input_abs_get_min() and input_abs_get_max(). Those are indexed by the
evdev axis code, not the channel number.

Pass joy->axes[i].code instead, matching input_report_abs().

Fixes: 6560cfcfb465 ("Input: adc-joystick - handle inverted axes")
Cc: stable@vger.kernel.org
Signed-off-by: Tom Fitzhenry <tom@tom-fitzhenry.me.uk>
---
Diagnosed and drafted with an LLM while bringing up Linux on an Anbernic
RG40XX-H; reviewed and tested on that hardware.
---
 drivers/input/joystick/adc-joystick.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/input/joystick/adc-joystick.c b/drivers/input/joystick/adc-joystick.c
index 71aa1f07bc44..2bf56ed6e35e 100644
--- a/drivers/input/joystick/adc-joystick.c
+++ b/drivers/input/joystick/adc-joystick.c
@@ -45,7 +45,7 @@ static void adc_joystick_poll(struct input_dev *input)
 		if (ret < 0)
 			return;
 		if (joy->axes[i].inverted)
-			val = adc_joystick_invert(input, i, val);
+			val = adc_joystick_invert(input, joy->axes[i].code, val);
 		input_report_abs(input, joy->axes[i].code, val);
 	}
 	input_sync(input);
@@ -95,7 +95,7 @@ static int adc_joystick_handle(const void *data, void *private)
 		else
 			val &= GENMASK(msb, 0);
 		if (joy->axes[i].inverted)
-			val = adc_joystick_invert(joy->input, i, val);
+			val = adc_joystick_invert(joy->input, joy->axes[i].code, val);
 		input_report_abs(joy->input, joy->axes[i].code, val);
 	}
 

---
base-commit: 046d10ff7e3fb7ba190c4bd99e6af7b6c202b2b3
change-id: 20261228-adc-joystick-invert-1dec08b95960

Best regards,
--  
Tom Fitzhenry <tom@tom-fitzhenry.me.uk>


