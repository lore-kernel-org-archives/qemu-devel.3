Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2429606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WqFmL7C1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbG5Z-0004vu-Ri; Wed, 09 Dec 2026 06:44:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xbG5V-0004ua-9w
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 06:43:57 -0500
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xbG5S-0006j2-D2
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 06:43:57 -0500
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bb845433b8so41125e9.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 03:43:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796816631; x=1797421431; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=pCb9MznATfUQAdHY9FniqbtbIdKAZLikzVJZnRoKWJA=;
 b=WqFmL7C1GLZndtm5fOc1y/15FBYBD0o7Fs2IQZ/2hRY+CYk/jIRuZdjZltJbMHLT6x
 Q3A8CXoaY2d691V133xskdg9vUT9PonTZsJypZsJrN+Vxb0szO775MVerweCcFRpGyWO
 +5wBC3HVYFHz4veFf+NmTbUAwVDuQaeSL9ZoILTfBDtGkc7kT2sexe+XlcQEAbzPI/Da
 rvhXDxfX1KMI9V7jzfvYS4zHf1zA4P8NH8cb0RpPmo8N0G8KwgrcyHGB6VGlQ41uNlBv
 wL7KNvdTYY++ANlxRFBMo8cUhRTUS/WOg3TTJwKeM14q5P3Y7563HKCcDFZXKluau+Eg
 9djg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796816631; x=1797421431;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pCb9MznATfUQAdHY9FniqbtbIdKAZLikzVJZnRoKWJA=;
 b=0jWEcba5PIFKi4/Y2e5SVUbclzuoC32kxIE/Erb3Sgl+DBw3gk9BMAzw6gff4zNlQT
 zXMV0i/K0a3j5gNI7NX1iBefDrlF14ZmmQKZJ6SuEESIDMLisVpqBUE1ijC6kgn91c+Y
 u3QHrgvomySZSIX7GOmX1Eqztz4h0stUHXn9MuZtEqUOO22kXRPBEYmUa/24R82x8MlQ
 6VE5EItdUgNm519GIDQQQuGYcXqOczxmKlB1RJtwuUH7+fOb5d01eecTF9DVW61Viq0e
 tkxuY6F6F++5J+zKlWw8v2i5JWzr9Q/iTW+bR6YcHFzXXWY3gO12iHkTXlEhfZVR8yCf
 ublA==
X-Forwarded-Encrypted: i=1;
 AL+hErE8wQpcxtdz+65gy2QXmNZTNjpw3acKv9xPJ6BHljTsksVYTKHMX3xsXnCX1B0lHFhaP+4ZQU0mnKpE@nongnu.org
X-Gm-Message-State: APuU4Z9vz+Q940URAq2B6aJhuSz6PIkzBciMBCNPBUtzgCPRB0ei0fdg
 Wo62dabIMsseSlvd5o7oAjBEviCbSc9zyNHQUwOe76tptfpXleEDxQe3cQWSaNDKEQ==
X-Gm-Gg: AZFdTZdKijNJ/B26FbxkrO+Mwtn9R5EqZTrL3n1vRekOGxZy7sV6s8c5lnhL6yb9PLH
 /sJn5vePxNv+lv9xXSglFn+al7++RNvF4OWmPhd1C8FCjRznR7L3fFIKqX7I0bzIya0dFRfK7rh
 wkwxLl5Qnl4b+8HDidnkVcUBh1vR3CR847NdO+LcZPewjaB90DhLK6QJjhVk8dpanP8gTCjtvMl
 Cn6DUhi9hsHoW7z3IsHLSEXiYFNcE/m01ItjbE1/iJxLhSb/x0AbFt54x9czFGsO88BH8/pJLE0
 EOpOPaUYSaQdpmvnc7UcvVAhWSFTmM73wDIZOBNhcC8c+OygxZKGuNqJg2JYTs9wFbziJuikqS+
 gaeun7W3dcfo3xOJ+FrBFRXKlNJxkfw1EosovixALRUbWV233kZuhhyI+TmYX9fq5vO4D6zLWgL
 XJkbHy+Ktc95ugHwxOOqlw+56sbTX2OWDtXiLDAzOZfuxGAU+kpze+Ed+qPj05XzPl6LPaP3moJ
 5KOAAgDyExp7LFqZ28Ssqmr6rvEj9dDNP8gmQbrUpdPTmerOD58j3wfxrVejSUwKKguuZ6/V6jP
 zLs8hhzZSF1khod1f9mN6pTusmIdEtPVXRTpVdTRyw3jB1sJLqH+hVXL5p8esgqnWOG7tiRGkm6
 6/ENWO5TKj2plsMM=
X-Received: by 2002:a05:600c:4ed3:b0:4bb:eafc:eb90 with SMTP id
 5b1f17b1804b1-4bc0fa79740mr463765e9.31.1796816631242; 
 Wed, 09 Dec 2026 03:43:51 -0800 (PST)
Received: from google.com (250.192.189.35.bc.googleusercontent.com.
 [35.189.192.250]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e023ca73f2sm6504928f8f.8.2026.12.09.03.43.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 03:43:50 -0800 (PST)
Date: Wed, 9 Dec 2026 11:43:47 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Eric Auger <eauger@redhat.com>
Cc: Tao Tang <tangtao1634@phytium.com.cn>,
 Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>,
 Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>
Subject: Re: [PATCH v6 33/35] hw/arm/smmuv3: Initialize the Secure register
 bank
Message-ID: <axk-81ePFaSyvWFL@google.com>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114162006.3648858-1-tangtao1634@phytium.com.cn>
 <axHatQzKVke9a3RF@google.com>
 <2d4b7703-c444-4739-a905-dce00ede3ce4@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2d4b7703-c444-4739-a905-dce00ede3ce4@redhat.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::32e;
 envelope-from=smostafa@google.com; helo=mail-wm1-x32e.google.com
X-Spam_score_int: -144
X-Spam_score: -14.5
X-Spam_bar: --------------
X-Spam_report: (-14.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.178,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 ENV_AND_HDR_SPF_MATCH=-0.5, FSL_HELO_FAKE=3.299, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001, USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 11:28:07AM +0100, Eric Auger wrote:
> 
> 
> On 12/3/26 10:10 PM, Mostafa Saleh wrote:
> > On Sun, Nov 15, 2026 at 12:20:06AM +0800, Tao Tang wrote:
> >> Initialize the Secure register bank (SMMU_SEC_SID_S) with sane default
> >> values during the SMMU's reset sequence.
> >>
> >> This change ensures that key fields, such as the Secure ID registers,
> >> GBPA reset value, and queue entry sizes, are set to a known-good state.
> >> The SECURE_IMPL attribute of the S_IDR1 register will be introduced
> >> later via device properties.
> >>
> >> This is a necessary step to prevent undefined behavior when Secure SMMU
> >> features are subsequently enabled and used by software.
> >>
> >> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> >> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
> >> Reviewed-by: Jim MacArthur <jim.macarthur@linaro.org>
> >> ---
> >>  hw/arm/smmuv3.c | 29 +++++++++++++++++++++++++++++
> >>  1 file changed, 29 insertions(+)
> >>
> >> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> >> index 9ca52a10a37..b37b388c75e 100644
> >> --- a/hw/arm/smmuv3.c
> >> +++ b/hw/arm/smmuv3.c
> >> @@ -297,6 +297,7 @@ void smmuv3_record_event(SMMUv3State *s, SMMUEventInfo *info)
> >>  static void smmuv3_init_id_regs(SMMUv3State *s)
> >>  {
> >>      SMMUv3RegBank *bank = smmuv3_bank(s, SMMU_SEC_SID_NS);
> >> +    SMMUv3RegBank *sbank = smmuv3_bank(s, SMMU_SEC_SID_S);
> >>  
> >>      /* Based on sys property, the stages supported in smmu will be advertised.*/
> >>      if (s->stage && !strcmp("2", s->stage)) {
> >> @@ -343,7 +344,16 @@ static void smmuv3_init_id_regs(SMMUv3State *s)
> >>      bank->idr[5] = FIELD_DP32(bank->idr[5], IDR5, GRAN4K, 1);
> >>      bank->idr[5] = FIELD_DP32(bank->idr[5], IDR5, GRAN16K, 1);
> >>      bank->idr[5] = FIELD_DP32(bank->idr[5], IDR5, GRAN64K, 1);
> >> +
> >>      s->aidr = 0x1;
> >> +
> >> +    /* Initialize Secure bank */
> >> +    memset(sbank->idr, 0, sizeof(sbank->idr));
> > 
> > Do we need this, I don't see an equivalent for NS bank?
> 
> to me the whole SMMUv3Ste including the back[] idr is zeored on instance init, memset(obj, 0, type->instance_size) in qom/objects.c
> so no need.
> 
> > 
> >> +    /* No stall */
> >> +    sbank->idr[0] = FIELD_DP32(sbank->idr[0], S_IDR0, STALL_MODEL, 1);
> >> +
> >> +    sbank->idr[1] = FIELD_DP32(sbank->idr[1], S_IDR1, S_SIDSIZE,
> >> +                               SMMU_IDR1_SIDSIZE);
> >>      smmuv3_accel_idr_override(s);
> >>  }
> >>  
> >> @@ -356,6 +366,7 @@ bool smmuv3_ats_enabled(SMMUv3State *s)
> >>  static void smmuv3_reset(SMMUv3State *s)
> >>  {
> >>      SMMUv3RegBank *bank = smmuv3_bank(s, SMMU_SEC_SID_NS);
> >> +    SMMUv3RegBank *sbank = smmuv3_bank(s, SMMU_SEC_SID_S);
> >>  
> >>      bank->cmdq.base = deposit64(bank->cmdq.base, 0, 5, SMMU_CMDQS);
> >>      bank->cmdq.prod = 0;
> >> @@ -375,6 +386,24 @@ static void smmuv3_reset(SMMUv3State *s)
> >>      bank->gerrorn = 0;
> >>      bank->gbpa = SMMU_GBPA_RESET_VAL;
> >>  
> >> +    sbank->cmdq.base = deposit64(sbank->cmdq.base, 0, 5, SMMU_CMDQS);
> >> +    sbank->cmdq.prod = 0;
> >> +    sbank->cmdq.cons = 0;
> >> +    sbank->cmdq.entry_size = sizeof(struct Cmd);
> >> +    sbank->eventq.base = deposit64(sbank->eventq.base, 0, 5, SMMU_EVENTQS);
> >> +    sbank->eventq.prod = 0;
> >> +    sbank->eventq.cons = 0;
> >> +    sbank->eventq.entry_size = sizeof(struct Evt);
> >> +
> >> +    sbank->features = 0;
> >> +    sbank->sid_split = 0;
> >> +    sbank->cr[0] = 0;
> >> +    sbank->cr0ack = 0;
> >> +    sbank->irq_ctrl = 0;
> >> +    sbank->gerror = 0;
> >> +    sbank->gerrorn = 0;
> >> +    sbank->gbpa = SMMU_GBPA_RESET_VAL;
> > 
> > That seems like a copy/past from the NS back. Can that be moved into a
> > helper that is called twice per-bank?
> 
> loop on the 2 indexes?

No loop needed, just call a new function twice, as now we have 17
lines repeated twice, we can move those lines bank-agnostic function:
void smmuv3_init_bank(SMMUv3RegBank *bank)
{
    bank->cmdq.base = deposit64(sbank->cmdq.base, 0, 5, SMMU_CMDQS);
    [...]
}

Then from smmuv3_reset()
smmuv3_init_bank(smmuv3_bank(s, SMMU_SEC_SID_NS);
smmuv3_init_bank(smmuv3_bank(s, SMMU_SEC_SID_S);

Thanks,
Mostafa

> 
> Besides
> Reviewed-by: Eric Auger <eric.auger@redhat.com>
> 
> Eric> 
> > Otherwise,
> > Reviewed-by: Mostafa Saleh <smostafa@google.com>
> > 
> > Thanks,
> > Mostafa
> > 
> >> +
> >>      s->statusr = 0;
> >>  }
> >>  
> >> -- 
> >> 2.34.1
> >>
> > 
> 

