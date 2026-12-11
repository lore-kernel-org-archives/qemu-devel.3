Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3D53606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 04:36:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WYwBnJvf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbsMb-0006k9-Si; Thu, 10 Dec 2026 23:36:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xbsMZ-0006jv-TY
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 23:36:07 -0500
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xbsMY-0002aQ-A0
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 23:36:07 -0500
Received: by mail-pj1-x1036.google.com with SMTP id
 98e67ed59e1d1-3b59eb092f9so326361a91.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 20:36:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796963764; x=1797568564; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=9N7ycr8rLTYDKOne9+eMD75Dv20Z9OamqhzL5IvNO9o=;
 b=WYwBnJvf4PExNWxRHxu6abVl0gn5KEB4TmNsDGbR1gXuJOVJWqQfhHwr24iEfKvo2e
 p8SYz5SbnHXNtoJlh69YIzn3S+0hdCPMjzv+WDLBBX1Ia2Vi8sJ9SqhS5R8ykbjVDi9J
 2ZEjvAotSHSJsW/fx52h+LdqFhQ5TT/l8nR+aSP9picuNZomcbOgzss8agN1NN4RzUgr
 m3wbAJRh4FZowCV/dasKGs2SSJnOFCWwiC9BI96QZWEU7FGUxbQkeCMzMYYhvAD3WoxE
 I+5vxveKOZ2faNZw6o+XmbnwUCVpUbU+NSr3imxtMmPMLriJu0f4zTqKO6iJAOAlgiFB
 Dd2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796963764; x=1797568564;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9N7ycr8rLTYDKOne9+eMD75Dv20Z9OamqhzL5IvNO9o=;
 b=DFzpk37P5n7pFUmeh6VmaXME3lylO9KLjYQ93y7rdLHaCJhu2l0D0r9nyr3ueoespq
 2HDxuCgoyx++X16IheGB1R5xMFcxEa5uge6YXN/AZUFs3rt2Ghf4cqfie0RtnZqe59B+
 vbHCS+rR8bHx80oYrrm5khYqzKZn5nNtwB+VCGs1IkTXIWf8DFc4fdog2w44YCSZVg5t
 aJfR2/sSr7SCeyAwk41zGI/fxKUFgtr6d/6eU6adoY/U1/69tKs4eiGwC9TzQfXrWeh5
 Or7EyiB0R5y0N48czCx8A0ESc49hJ4FeAJFIo/U+MFlN1cUN2XI6oxXYcCvsU2yWK3y/
 mMkw==
X-Forwarded-Encrypted: i=1;
 AL+hErGuFUgEssCZEno62aGqqgPLZAB4iZB2+AdIfnmpkGcDLx+7jTbY4XxVH4xiRu6sdaEUfO0NwsaSfwFZ@nongnu.org
X-Gm-Message-State: AB4q+uE3t8W+6GKruqLW1mfeLmnYeRix/Oqf9CXfaIIkjf3ywst+PXmR
 cnRKR0phRHpZjK/tRQ7u6H9fujbHQ+00Zk1vne+F84reu5VU+sQ4s+44vrf7pMtq5Og=
X-Gm-Gg: AZFdTZcarYAze+R8KMrvsuLaC22/azMJU5inMmzo9IslJRlZMRjfzVXRXmgO9wQp7t1
 rg5zlzaqzXbMKyjS+kEWbWHEQ/iLAKStw6J3y3dFlNTiGP3BrHrXUI7iuli5cezfymgJknD3IHW
 UHLQeh6cqAgUTD17q2I0NaMZwK/ShNAsUXpygtoPMgmj8eWTjhLcegGFklopcK6geZmntJK2Gf5
 BiiqwfFWcg3TQDvULbdKVnF2C9BncS0ueFWpzPaqr47cn3171yK0yGj0AwvHnDe448vQFouuHoF
 kH253OBHk4F3LX77kurlvpQKFXoi9ZwTjchJCJhfi/cZZZAs0kpqa67ll8JCfCwfc1AVU+V7qrj
 ROcpVFdwan+q6aznSi4HUa1IqhlW4wRn2Qgp1PS0ZUFC0KFc7AOuKkIy2P315ed4dklKo2lMKI5
 xX6TUZEFB7OhhKbF5nXSDmDWIhh4VXEvVMS2H7sEmvkseVcyYoWrdjtijJmOG+ecyVSa8kbHtB3
 3lOl+xCfK1HRLyF03dMVFPZ+fcR7+tu4VCW0bGX6GVFH3o2FuQEJb/d1/rYN6015CiQ+6mZaH7K
 2gAgv/rmAeccvqqTfukehMa4Mcmqny3stfkGmGwmOO9tFfjAHVfkrXg+CHpOFSMCule2FMX35WI
 LWqztU0gj
X-Received: by 2002:a17:90b:4d0a:b0:3b4:a6ab:b846 with SMTP id
 98e67ed59e1d1-3b8c2f668e6mr263805a91.17.1796963763970; 
 Thu, 10 Dec 2026 20:36:03 -0800 (PST)
Received: from [192.168.0.15] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf339f31sm1226124a91.1.2026.12.10.20.36.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 20:36:03 -0800 (PST)
Message-ID: <181e9744-15c7-4dd4-bf9d-76dcd82b6cdd@linaro.org>
Date: Fri, 11 Dec 2026 15:35:57 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 2/2] linux-user/mmap: fix MAP_SHARED_VALIDATE for guest
 page size != host page size
To: =?UTF-8?Q?Alex_R=C3=B8nne_Petersen?= <alex@alexrp.com>,
 qemu-devel@nongnu.org
Cc: Laurent Vivier <laurent@vivier.eu>, Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
References: <20261208162237.307061-1-alex@alexrp.com>
 <20261208162237.307061-3-alex@alexrp.com>
 <27499b9c-543b-4dce-9916-2c9e1ea8ec07@linaro.org>
 <d61c8370-7d22-4ae3-bd62-1073a2b21163@app.fastmail.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <d61c8370-7d22-4ae3-bd62-1073a2b21163@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1036;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x1036.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 15:19, Alex Rønne Petersen wrote:
>> It also doesn't make sense to use MAP_SHARED with MAP_ANON.
>> We're using anonymous memory, not sharing with a file descriptor.
> 
> I hadn't thought of that, but it does seem obvious in hindsight.
> 
> The function should probably just be simplified to:
> 
>      static int file_anon_flags(int flags)
>      {
>          /* Nothing to do for guest anonymous mappings */
>          if (flags & MAP_ANONYMOUS) {
>              return flags;
>          }
> 
>          return (flags & ~MAP_TYPE) | MAP_PRIVATE | MAP_ANONYMOUS;
>      }
> 
> Does that make sense? If so, I'll send a v2.

Seems reasonable.


r~

