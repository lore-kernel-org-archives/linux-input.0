Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.72.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797136501;
	b=J+uO0zXo001Ic1OpEGLzz057V9SgR0SeEZPfJSw1gHZtKwopcHMl3FNMNUOrTAg63VMp
	 X4wYvaYw6gfSAdswco8gPJ7me/e/K2LMazpIMHKcvv5lTtB48SEOqY0UQQbToSAWznJBx
	 z1wL7oQ8MYNQmnTh5Kt2QuLSf/2FZub6mf56G4p76eHjHIJKgG3CqB3Kh+rqNveQT/ZKZ
	 ThreTkqqB2l50Na12/bBITSP79nPfsXF7n+QxK1XFFVtVVAeDFxLGz+Kwvw3YRehcg4Kn
	 jkAA18VaM1IgM3BREfzW1hEHVbmEqXNCN+icqQL2+ZPYt84AzZL0h5vSBsbmtw/JGZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797136501;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-JNJ:X-Apple-Category-Label;
	bh=oNJGmByt3wMSh9mDzl7sUL+83S89L1An+M31sGXYWLI=;
	b=geesfY2BMuh5RRfmdEoeohKw1K+Yi9SMNLaFiJi5Eq+Gg0SqIyDqGIjGaZvsx+IW1mUt
	 G8XzKn0ZbKzoF7PRHPQZC01IDV2IXSclCcpj/0wPq+Y+JUW0ALGWQbHBDCCwAaETHXPn7
	 yJBX6pYk+madwW53V+5k7nn0KmLZRKUVPhEm/H7uzWjLRhZFm+3MiGZQAS75d+JlsQ0Is
	 MU2R3hwQIy48GDEYP03C6+zglV+stPhqNQMFd6enybVhs3ycZfbLBlcmtiVwFocLOqinH
	 05pgK26h/FQUPQi0K49SAXQ8qEkGlzhoc19H0bPc04lFEv5CK1HeFeIqUNYb4mxNhIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=wakhQyUR;
	arc=none smtp.remote-ip=57.103.72.221
Received: from outbound.ms.icloud.com (ms-2003k-snip4-11.eps.apple.com [57.103.72.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14CCF606A31D
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 04:35:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14CCF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=wakhQyUR
Received: from outbound.ms.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-3a-10-percent-0 (Postfix) with ESMTPS id AA6301800104;
	Sun, 13 Dec 2026 04:34:57 +0000 (UTC)
X-ICL-RepId: 01a26dae-bbdb-749a-acf6-6b3f1f5dd465
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1797136500; x=1828672500; bh=oNJGmByt3wMSh9mDzl7sUL+83S89L1An+M31sGXYWLI=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=wakhQyURLb3E6//pf54+Un3eu50kw22vKeuopmdgBJkQMEMFTGESLeYKP9hS437oCkTgPt++C7B9c8lCFflXtxaAz4DLCSHNygPmAoQq46TTwl9zyLvxhnLRtZHamLz8KL7L8X1QPEQXHYAysbZCajyK0ssAMdYKuj/QKjRbqgq1FkTqfSmK5bCxKbM6MJjSJrHile0aD3Jf3swMgYMGcz3usDCMUlNiK+NB+WtLp4s7gv6uYpLwS5K7nGYbOS3hb8OlA6IAQoW/qeHicSWWqOlotTQ35M0KYixNGZ9Z5rTqHz0oLOxfNSuLRcFM4w5IM8MNGHV3JpE1yS8v5Rzs6Q==
Received: from komputa (unknown [17.156.208.39])
	by p00-icloudmta-asmtp-us-west-3a-10-percent-0 (Postfix) with ESMTPSA id 9DAD918000D8;
	Sun, 13 Dec 2026 04:34:56 +0000 (UTC)
From: Cristian Mazzotta <cmmazzo@icloud.com>
To: i@rong.moe
Cc: aczubak@google.com,
	bentiss@kernel.org,
	dmitry.torokhov@gmail.com,
	aer@tuxedocomputers.com,
	jikos@kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rydberg@bitmath.org,
	cmmazzo@icloud.com
Subject: Re: On the hid-lamparray design
Date: Sat, 12 Dec 2026 22:34:55 -0600
Message-ID: <20261213043455.24946-1-cmmazzo@icloud.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <585f579f-7bd8-455d-a5a0-d0a800ca298a@tuxedocomputers.com>
References: <585f579f-7bd8-455d-a5a0-d0a800ca298a@tuxedocomputers.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAxOCBTYWx0ZWRfXwi/YzeZ9XWpy
 NCdY3eH2dCl/l9FMrTtf26Gfn0LMMUTHo6WeX4s7UZQ/9zuym6kXNHUfiR0rq+pRJsU1iZHdn6C
 EM1FATcixo0MQFMVnGeOBeLQIOc/xSw=
X-Authority-Info-Out: v=2.4 cv=FsmQbGrq c=1 sm=1 tr=0 ts=6b1e2072
 cx=c_apl:c_pps:t_out a=kRaGL2Q7qLiahLf3O6OaIA==:117
 a=kRaGL2Q7qLiahLf3O6OaIA==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=zMoZyIPnO1cA:10 a=VkNPw1HP01LnGYTKEx00:22 a=EYaFdmsEC1CjpenOt5ir:22
 a=5dLkQmbtQYkJk1E8iZFh:22 a=ixEOcjB4NmNDb7hDGzsA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAxOCBTYWx0ZWRfXz5O+Fn6yFxWl
 /lHg8QKxwD7KOj+3mqtGRhFOBOQHGqsjry9Nw/Y2AnTlXguAxaXkPeoJqQXmvoyIGmAGBeAFaRb
 iH/2UCp8CDjEC9idrEDJlH7QB80QTo77gF/BE4wvVXhLV9BIhgEZ79QX2GkuB7zj6HrcOqRJCP4
 SATQGtCgKXfwIQeseTqAfanU9OKOmpE0qYjv5WG4FAkYNWdEqcW0iXjI7yiRAnIaS13I8Li5ze/
 vx0no6ZXhdqKxEZPHdD0jQ0Zodhd5sw/1UWUrIY/CYBxXgEPGUzcLzwPIega8yLCHdPMODJukby
 w+cUHEnwwGoAYluGLPxKDRLpeU9D5A3E9GZnA9U4obrVtqEoWd1Ks8J9xtXqEY=
X-Proofpoint-GUID: 5bOhB_oCFKF8LEanDfpysHeIYtWqDEpy
X-Proofpoint-ORIG-GUID: 5bOhB_oCFKF8LEanDfpysHeIYtWqDEpy
X-JNJ: AAAAAAAByWZ4vbPQsLkzQMb3EKAAtEj74JlQ6fewl1T2N9eiZ2b/78DBp0FXkkS/ag04eG
 9Gqpgnl98b4aqbXrddBvswrfmugVcbSjjWBLsxP0rzF7X1ExY07uz+dfbywzVslCtFa9uq
 yqTIRWlboRcZ+R89koJIGVOuAazxjSBZObtfKnfWt0mrB1DMFBa7zNuQNQ6mQDRE6zxqko
 gae8oTpIQYVqvvl0ANGjt5e5mvZnGo7f9hgpbdVnJ5fMJN8CszzOHalmet6uuccQ33OuW/
 MpydtVEed5nap9ad8ClFigH+2dNQAFrILk6tg6bvn7UqK5RXI4HC/jfkWp70dAUGxWa2UK
 BNRb3pz0wiV56cJIpjzbSq2PtQS4OhdDZiI59YfwnUD9MwlH8MQ/ogCtsbPzZwRGWuvS04
 B1RDLkpLtNMGQ/rLx37PUY2O0MsVgMNHeAs9u7729bZ/0eGxizlCOf1qYCn4VrrXQAIwVI
 h0tQozLvuc6Y4y6BXZJZbq482qFC4cibYF6VHYpgOTkD8jn2NMqzE2oVmAoY3kKvUD65JF
 eaFsTeUNEN3PWqALynFdcJCAiUFO9P8nA4fnpxiKERX+KKgz7sHOWDTafaOXRaKLrJyaOu
 0FMUzoJ63BrWdHYzwa1NjpJEhkIfihQyrY/pqdAfFuGwrEhcloSpaVshO2NgTxx/18ezzi
 fKxuBaFyAyf/ZV2iU5+pKNlNJ1Jn2k2Dn6/xPgghjZ3GTsU5HoCpS3RqTGHxCq+Rxas5U4
 lYohH4dbvTmQmlDYiMZVlfZsiF9ExZbaz2jBDmmvoFYfa1X0gEEojwv/2KPQxGEzNJh8y2
 SOQBKEb4HOrU/BsCxtXc7jJCkGIMn1vh2DMpeSkRixC1Poxt0Z68V6rEAIyix5Ib+P9kOE
 DennTaPbNweJQy7dl+ZLCzgRjopJYTAW0ufWuUjdTCQOTaDpnro8sy2RBm6l0CGZnZVtBF
 UEK/yXd6KZK7k4ubGrGzfytLUKncCA7M6YVj1S3YOChy8/1Z2jV9Hssi7QDlRWEuZnbLwj
 VsXaVb8vyXSXsB6WT4f4xUUc2RuAOOLjLyjD2O1hzQGLWpxvjkSSFWvtRXhgdDH0qnqKPM
 D7wSNGcC/fzK4Q21ik+g+uchil0JaIK73KvhH9RSABqI0gAptVkVkGlNXVSi0DZQrWGvob
 7HAn+22uOpYOKVgzJq+yDLef/foHj6wElDC2vJbVuO9sP8eNdfLroTxJ2CubJGwjmFkrBc
 bfzhuwnRF/avJ56VhZaYcemr3n08+JBWdIK7rTulN2SJ9EhZs2H0ngWQ
X-Apple-Category-Label: MTAwOTY2NDY3NDc6JGNhdGVnb3J5JF9QZXJzb25hbCw=

Hi Rong,

In Aaron's series, I initially said I'd look at the concerns regarding
my work, and I did briefly. However I think I should bring some input
on your series too.

I believe the overall setup with your series is superior, though I'm
not a maintainer and have very little experience with HID. When looking
at this however, I don't think this approach for LampArray devices will
work on all devices. To be specific, if the plugin discovers LampArray
reports with hid-input, it will fail to find my ENE controller because it
doesn't have an input application; hidinput_connect() returns at
IS_INPUT_APPLICATION before report_features() runs, and the plugin never
sees it.

Here's my dmesg log for my ENE controller (on Aaron's v7)

    [    5.405682] hid-generic 0018:0CF2:5130.0008: hidraw7: I2C HID v1.00 Device [ENEK5130:00 0CF2:5130] on i2c-ENEK5130:00
    [    5.410468] hid-generic 0018:0CF2:5130.0008: LampArray device registered

When compared to my keyboard:

    [    1.360788] input: ACER Keyboard as /devices/pci0000:00/0000:00:14.0/usb3/3-6/3-6:1.0/0003:05AF:767A.0001/input/input3
    [    1.427518] hid-generic 0003:05AF:767A.0001: input,hiddev96,hidraw0: USB HID v1.10 Keyboard [ACER Keyboard] on usb-0000:00:14.0-6/input0
    [    1.428889] hid-generic 0003:05AF:767A.0001: LampArray device registered

This isn't a one-off case either. I'd assume it'd be the same with
motherboard RGB headers, I2C controllers, and alike -- the ASUS Prime
B650-Plus that was reported to work on Aaron's v6 might be affected
by this too. My ENE controller also has 2 zones on it, which is likely
similar to many of these affected devices, and I have a local fork of
Tim's v4 with support for multi-zone devices so I can help add support
for that.

If we build off of this framework, I think we should figure out how the
plugin should attach to a device with no input applications. I'd be very
happy to work on it once we decide on the best path, or otherwise test
if you already have something. I believe this framework would also make
it natural to add multi-zone support, and maybe other advanced features
in the future, so I'd be really excited to work on this.

Best,
Cristian Mazzotta
