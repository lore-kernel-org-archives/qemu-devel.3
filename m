Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE99606A330
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 18:12:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lxHrQHRP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xazg1-0002AN-Na; Tue, 08 Dec 2026 13:12:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xazfz-00020X-IQ
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 13:12:31 -0500
Received: from mail-qt1-x82f.google.com ([2607:f8b0:4864:20::82f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xazfx-0001b8-SS
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 13:12:31 -0500
Received: by mail-qt1-x82f.google.com with SMTP id
 d75a77b69052e-55d2d380f6aso493111cf.2
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 10:12:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796753549; x=1797358349; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=jn3CQA4q+6x288282fjkmR4hMeLvio+pf2ZrawKD75w=;
 b=lxHrQHRPLTnVTV0lSwrMy3f3NyAYO/4c+mL0t0GXgJCdSIWcoRq14wypvlWkF1qT9d
 i9haUq29eU6uJLEZV7aht7hYWGUCHLVq6qazPvgIBG0A6Jxf79ur/6z8epWEoZ2uGEux
 u/oQuoGOo7iDiN7EXRfz9NgSyp6m0YYIBAlPwegutIHATFmZY2OI+7DKFkGQxgmVhTiz
 HGpMD+hDQuz9yj9gVNtZemOdPBOsyE1XdLgVLarxRsCxEo0eu5rr/oBOeXoAhk+GXCGg
 sJC99Gb/lmzBW08riVW9qi7AYbSHVTo9bYfSLCPkNC2YB8NzdiILDHF28Pw6JEBEmtye
 12xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796753549; x=1797358349;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=jn3CQA4q+6x288282fjkmR4hMeLvio+pf2ZrawKD75w=;
 b=WNjz57/6ZlsZsuy4Lxm08ZW2mQ6FSzeWiwQ0eVpOeOe5wm2s5MXnsC37pRWPeomxXy
 BzIVWxcnNVMADdOmbPy84FZDm5W9WJRubcGh3WSIIG7+vw9uxDQ1f3rqodt6rGqqi3sm
 TEoTNbB3L8DbDKlil9aS0mVQqfkOEW5rdHVqmjIyz1vEVNJf4eXWFuG7kyR+N+3R3s1I
 I8G+B93VAheJy+Mlgy1HpcSXtys5gEWbMcnvdT+HDslURB8tKAr5TzGanTIajoRTfr4e
 7kxntfeyxCBlqQ7ZkP+PIAyf280ujk4xq6JRUPS5Czt+DwzWVteGBT1k5kSD+M9KOjep
 Ux2w==
X-Forwarded-Encrypted: i=1;
 AL+hErHMKFAEAKmbPtYFOvFylUoekt8X/FKehCYCRc+V2I/aUENLC9if4hNr1g80l9lCLiR0C68C4+FdKMGH@nongnu.org
X-Gm-Message-State: APuU4Z8ROh/YqbL7mfbuF0kuHZf27KZLXTb/eeM36c6bGM3AFuHVTnLb
 MUbds8iDHPA0QPti+6HC3uQut6XVWeQ+g426xbJ+KIl2euxwNsXiP8Jm4iBlKaEqHzzetJ/nDXF
 Di7fm
X-Gm-Gg: AZFdTZfO1318bR0j+LHqCT2pIcU/s9b9+GRPA5UMHZzIjsuqXRsZ84dbRFvBfF7LKRL
 AS6gG2q0w5Vx4ZL5fQfHEBNb9IGd9zeo7I2hRE3tPLZfG21HYmon193CVQ5pVR4+XYCdLgqbUby
 TXw71SkSLx5Y4A/VgMC/f7zqO4IV3KMYwuGIFANlD8bfsSR2abs1yqXa0n+UUlk/DcWAYijNRxY
 5N2AJCV0a8ABwztne74cG+794HR0D10PEK4GcsWDGRsj/0qvZK93noFQ8XYF9TDUoyGnZi/PwdW
 +eeSOmRYVdDzyGVYM9hpWtpIZVUPhG3AJlAPwI2mZHiH04WvjLokEQuBVFq/X/AM2BNbCTP7zvZ
 +rf1+i1SuQeVHrkkeJmUMIAZiTkw9gSL1/IA7fBET4jWwE6jc5tjoeBiuYHx6lYDAcqhWr0o6+X
 4T25ME/f1T/7JGdsTfSa4TPl9Pva0/zLmyClE6j+ObcieFmbcH/Qf6JXKNZLmJjf9vCTVzkc/Z9
 hWTVjhTv+EmSrlIwHod9NTq9YZaoIgdibajtEd5lNUaPFXRpFpFtuV4/PnI8Zf4vC8W46vEQ940
 bW4rdbXCSknz4uij5IaIW166VSzYUZ1rzA/BjmqY+niOJDqMhcBAtVvOTLDkxQNf
X-Received: by 2002:a05:622a:5c09:b0:55d:2e60:886c with SMTP id
 d75a77b69052e-55e389707d3mr194446351cf.16.1796753548356; 
 Tue, 08 Dec 2026 10:12:28 -0800 (PST)
Received: from [10.11.95.247] ([168.148.246.34])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55e7c4cb7e4sm2069551cf.29.2026.12.08.10.12.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 10:12:28 -0800 (PST)
Message-ID: <2f913206-1de1-43cf-8906-a6e3beb67916@linaro.org>
Date: Tue, 8 Dec 2026 10:12:25 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/1] ppc-for-11.2-rc4 queue
To: Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-devel@nongnu.org
References: <20261208102423.35153-3-harshpb@linux.ibm.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261208102423.35153-3-harshpb@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::82f;
 envelope-from=richard.henderson@linaro.org; helo=mail-qt1-x82f.google.com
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 02:24, Harsh Prateek Bora wrote:
> The following changes since commit 1774f2209b91274da1b83294a08ae1ab08995cd6:
> 
>    Merge tag 'misc-fixes-pull-request' ofhttps://gitlab.com/berrange/qemu into staging (2026-12-04 08:23:27 -0800)
> 
> are available in the Git repository at:
> 
>    https://gitlab.com/harshpb/qemu.git tags/pull-ppc-for-11.2-rc4-20261208
> 
> for you to fetch changes up to 348c92bd441ae41422bb400780352321e29749ea:
> 
>    hw/scsi: send error response when descriptor validation fails (2026-12-08 15:47:56 +0530)
> 
> ----------------------------------------------------------------
> ppc-for-11.2 -rc4
> 
> One follow up fix for a security fix already merged:
> 
> * hw/scsi: send error response when descriptor validation fails

Applied, thanks.

r~

