Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95CBA606A31D
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 14:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (4096-bit key) header.d=ilande.co.uk header.i=@ilande.co.uk header.a=rsa-sha256 header.s=20220518 header.b=K8IjA71M
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xckbZ-0000yl-29; Sun, 13 Dec 2026 09:31:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.cave-ayland@ilande.co.uk>)
 id 1xckb5-0000x7-Bj; Sun, 13 Dec 2026 09:30:44 -0500
Received: from mail.ilande.co.uk ([2001:41c9:1:41f::167])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.cave-ayland@ilande.co.uk>)
 id 1xckb3-0003tE-Iz; Sun, 13 Dec 2026 09:30:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=ilande.co.uk; s=20220518; h=Subject:Content-Transfer-Encoding:Content-Type:
 In-Reply-To:From:References:Cc:To:MIME-Version:Date:Message-ID:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID;
 bh=jIytKkjSqeV1EvsXhOUVIwsA3oKX6ox4GKo7z2IjI3I=; b=K8IjA71McWgFbEEvUxcTbLXiXk
 +9oK8LQc36bqQZnoXgg+VWACZoO2c7jnaayiMJTZWPtOufmixa2kErNWN6/pvKnO90KhTbDW0hG6C
 WcSyCFqlh8BpV+FnFX5LBqjVW3Yj7YQgZjm3ArZSAHoDAa7xl745AtSAc6ibjrvI15mE0f5E+DOB7
 0bvpq/FdqwBOGPH7VNwGJ7vgJZWujJhFSJO9LfEXxT1bwCETAHA1Ixnb3OrtfzXOneroKbBVCWppP
 tHKGOzkx9ksXvU+9kITRbYBZOtodIGSWwdRgLnnTQ4J0sU0LeNH7v5Wlg4uS0loPz4yCzXqi/Gd+I
 F4T852fEANOJ1X26TRUTH6wwsqtHdcxYlIKGhVcTnzHO2tFywwtVI4IRuzBo37o92pONHZKfwIyG+
 VE8jhCxyWS7sh4OW0K7RzNUuih3uyHnfQwKPT1WZd7H/I/xDPx/OE9mZAZRU/iZxCvnBHzRW0Ka/Z
 7eA2As0tpdb4Yz+ZLTetNtAUEpZXF52xK4V3BYJTZCrJVz2342SnmlBQvJBeeZ8mXKK2iQDfroq+G
 /3BJirv9NFiei9USF3EWaD6Cdw6fAteCdyCzveNkwM07xng5u14hwPsL27xXBRkIdHbFL0sadmdBJ
 0H0DSs1sS8YFD54Pps3egL8GjWbaVP5ABS21di4aA=;
Received: from [217.155.175.48] (helo=[10.8.0.6])
 by mail.ilande.co.uk with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.94.2)
 (envelope-from <mark.cave-ayland@ilande.co.uk>)
 id 1xcka3-00CXdd-SS; Sun, 13 Dec 2026 14:29:40 +0000
Message-ID: <55f751f1-d46a-485f-84fb-01616954c000@ilande.co.uk>
Date: Sun, 13 Dec 2026 14:30:36 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Dmitry Pimenov <sun4qemu@gmail.com>, pierrick.bouvier@oss.qualcomm.com
Cc: qemu-devel@nongnu.org, qemu-trivial@nongnu.org,
 Artyom Tarasenko <atar4qemu@gmail.com>
References: <20261114162002.1995864-3-sun4qemu@gmail.com>
 <CAAM0arP89Yr1fU5r5KPxLqAGnUt6QAy3uta7Ztoj_jm5CBZaPg@mail.gmail.com>
 <B2788CCD-4F6C-4D7D-867D-02E654E0DB15@gmail.com>
 <E8EF7DEC-99B2-4FD8-BFEB-352A4CA34307@gmail.com>
Content-Language: en-US
From: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>
Autocrypt: addr=mark.cave-ayland@ilande.co.uk; keydata=
 xsBNBFQJuzwBCADAYvxrwUh1p/PvUlNFwKosVtVHHplgWi5p29t58QlOUkceZG0DBYSNqk93
 3JzBTbtd4JfFcSupo6MNNOrCzdCbCjZ64ik8ycaUOSzK2tKbeQLEXzXoaDL1Y7vuVO7nL9bG
 E5Ru3wkhCFc7SkoypIoAUqz8EtiB6T89/D9TDEyjdXUacc53R5gu8wEWiMg5MQQuGwzbQy9n
 PFI+mXC7AaEUqBVc2lBQVpAYXkN0EyqNNT12UfDLdxaxaFpUAE2pCa2LTyo5vn5hEW+i3VdN
 PkmjyPvL6DdY03fvC01PyY8zaw+UI94QqjlrDisHpUH40IUPpC/NB0LwzL2aQOMkzT2NABEB
 AAHNME1hcmsgQ2F2ZS1BeWxhbmQgPG1hcmsuY2F2ZS1heWxhbmRAaWxhbmRlLmNvLnVrPsLA
 eAQTAQIAIgUCVAm7PAIbAwYLCQgHAwIGFQgCCQoLBBYCAwECHgECF4AACgkQW8LFb64PMh9f
 NAgAuc3ObOEY8NbZko72AGrg2tWKdybcMVITxmcor4hb9155o/OWcA4IDbeATR6cfiDL/oxU
 mcmtXVgPqOwtW3NYAKr5g/FrZZ3uluQ2mtNYAyTFeALy8YF7N3yhs7LOcpbFP7tEbkSzoXNG
 z8iYMiYtKwttt40WaheWuRs0ZOLbs6yoczZBDhna3Nj0LA3GpeJKlaV03O4umjKJgACP1c/q
 T2Pkg+FCBHHFP454+waqojHp4OCBo6HyK+8I4wJRa9Z0EFqXIu8lTDYoggeX0Xd6bWeCFHK3
 DhD0/Xi/kegSW33unsp8oVcM4kcFxTkpBgj39dB4KwAUznhTJR0zUHf63M7ATQRUCbs8AQgA
 y7kyevA4bpetM/EjtuqQX4U05MBhEz/2SFkX6IaGtTG2NNw5wbcAfhOIuNNBYbw6ExuaJ3um
 2uLseHnudmvN4VSJ5Hfbd8rhqoMmmO71szgT/ZD9MEe2KHzBdmhmhxJdp+zQNivy215j6H27
 14mbC2dia7ktwP1rxPIX1OOfQwPuqlkmYPuVwZP19S4EYnCELOrnJ0m56tZLn5Zj+1jZX9Co
 YbNLMa28qsktYJ4oU4jtn6V79H+/zpERZAHmH40IRXdR3hA+Ye7iC/ZpWzT2VSDlPbGY9Yja
 Sp7w2347L5G+LLbAfaVoejHlfy/msPeehUcuKjAdBLoEhSPYzzdvEQARAQABwsBfBBgBAgAJ
 BQJUCbs8AhsMAAoJEFvCxW+uDzIfabYIAJXmBepHJpvCPiMNEQJNJ2ZSzSjhic84LTMWMbJ+
 opQgr5cb8SPQyyb508fc8b4uD8ejlF/cdbbBNktp3BXsHlO5BrmcABgxSP8HYYNsX0n9kERv
 NMToU0oiBuAaX7O/0K9+BW+3+PGMwiu5ml0cwDqljxfVN0dUBZnQ8kZpLsY+WDrIHmQWjtH+
 Ir6VauZs5Gp25XLrL6bh/SL8aK0BX6y79m5nhfKI1/6qtzHAjtMAjqy8ChPvOqVVVqmGUzFg
 KPsrrIoklWcYHXPyMLj9afispPVR8e0tMKvxzFBWzrWX1mzljbBlnV2n8BIwVXWNbgwpHSsj
 imgcU9TTGC5qd9g=
In-Reply-To: <E8EF7DEC-99B2-4FD8-BFEB-352A4CA34307@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 217.155.175.48
X-SA-Exim-Mail-From: mark.cave-ayland@ilande.co.uk
Subject: Re: [PATCH] docs/system/target-sparc64: mention sun4v-qemu-kit
X-SA-Exim-Version: 4.2.1 (built Sat, 13 Feb 2021 17:57:42 +0000)
X-SA-Exim-Scanned: Yes (on mail.ilande.co.uk)
Received-SPF: pass client-ip=2001:41c9:1:41f::167;
 envelope-from=mark.cave-ayland@ilande.co.uk; helo=mail.ilande.co.uk
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08/12/2026 14:36, Dmitry Pimenov wrote:

> Pierrick, Mark, who should pick up patches for docs/system/target-sparc64.rst ?
> 
> If anything is missing, wrong or needs more explanation, please let me know.
> (Also added qemu-trivial to cc. )
> 
> This patch is Acked-by Artyom Tarasenko, Sun4v/niagara maintainer
> 
> Regards,
> Dmitry.

That's fine, I can queue this along with your other patch when the 12.0 branch opens.

>> On 23 Nov 2026, at 10:23, Dmitry Pimenov <sun4qemu@gmail.com> wrote:
>>
>> Pierrick, Mark, a gentle ping,
>>
>> Artyom: thx for your support, I hope the project will be useful for the QEMU community.
>>
>> Regards,
>> Dmitry
>>
>>> On 14 Nov 2026, at 17:31, Artyom Tarasenko <atar4qemu@gmail.com> wrote:
>>>
>>>
>>>
>>> сб, 14 нояб. 2026 г., 17:21 Dmitry Pimenov <sun4qemu@gmail.com>:
>>> This patch adds the reference to sun4v-qemu-kit; it builds the set
>>> of firmware (hypervisor, OpenBoot and binary set of machine descriptions)
>>> for the Niagara machine based on the OpenSPARC source code archive
>>> with some changes and build tests. The kit can be used instead of
>>> S10image/ firmware.
>>>
>>> Signed-off-by: Dmitry Pimenov <sun4qemu@gmail.com>
>>>
>>> Great work, Dmitry! This is really important step towards making OpenBoot really open.
>>>
>>> Acked-by: Artyom Tarasenko <atar4qemu@gmail.com>
>>>
>>> ---
>>>
>>> Artyom, Mark, please look at this project.
>>>
>>> docs/system/target-sparc64.rst | 4 ++++
>>> 1 file changed, 4 insertions(+)
>>>
>>> diff --git a/docs/system/target-sparc64.rst b/docs/system/target-sparc64.rst
>>> index 97e334b930..24d5883cf5 100644
>>> --- a/docs/system/target-sparc64.rst
>>> +++ b/docs/system/target-sparc64.rst
>>> @@ -20,6 +20,10 @@ and is able to boot the disk.s10hw2 Solaris image.
>>>                         -nographic -m 256 \
>>>                         -drive if=pflash,readonly=on,file=/S10image/disk.s10hw2
>>>
>>> +Alternatively, sun4v-qemu-kit https://github.com/unix0cc/sun4v-qemu-kit contains
>>> +a set of components (hypervisor, OpenBoot and machine descriptions) for building
>>> +the Niagara firmware based on the OpenSPARC code.
>>> +
>>> QEMU emulates the following peripherals:
>>>
>>> -  UltraSparc IIi APB PCI Bridge
>>> -- 
>>> 2.43.0

ATB,

Mark.


