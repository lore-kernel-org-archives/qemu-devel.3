Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9AC6606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 21:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KaK49kOi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irkHfQaY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdDFM-0007go-W9; Mon, 14 Dec 2026 16:06:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdDFL-0007gT-95
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 16:06:11 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdDFJ-0003td-5F
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 16:06:10 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEK9jMC2405095
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 21:06:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 jB6oQ5kmI40uXufmqMZAZN3bKsKB/FRfu3CjOhp4yCc=; b=KaK49kOiwBD+c8/3
 UlZSPUI1MzTwHdS6b0RYHA3Pl9Ql4njwu0ClEF/5ECCc6PSxc21Hm+sE0il+1uk1
 tFm6sGJi5tTZlNhASPzxiaXB04a7mYjquHZh5TdKsd4dlSnn+ON1a1UBBF6KqNfo
 8q8fuuqf8Ew3nLuVS9/dEFROYAqxpeAtlM/asEwYnkfVFcbUJm1TfST8qn+TSRQn
 SewIMERO5JUFzHiCkjpMfLPZNCPuxj8Smn5YAtDOPbyxdVb5iIYHUdSa9jBIVUI3
 Wp7G9MYfyaTIDusRB4NaQtDJS/t+JCXK0SPbUP+EDDsrJSIWQelLDWAFT8t/xaW0
 8udqyQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9faf60-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 21:06:07 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-9213659143bso74681866d6.0
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 13:06:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797282366; x=1797887166; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=jB6oQ5kmI40uXufmqMZAZN3bKsKB/FRfu3CjOhp4yCc=;
 b=irkHfQaYToG0avht1k2BuJK5C/b+9N9wF73o0b4YzLS890Ry4/yJdImC2vGtpif4um
 WTxuSzzzJ9LDZLjrfuJxQHn6eXrLj5cctjQNz/PpX4GhTyAQSP90ok1/yhcc+1z/34kl
 Yc32ssnG2/yDpw82fE2WLWPgjVT2cJ7JoY1NJgL30zF54A3RM7Rj3COJ/D8zt9BUc51/
 DQCt/msx+7hYft+xEQcvK8HpQM3hICW/4aNz/Cef9cM0ehmQ1MuSdsmkTSBC4T/XnBLp
 OylvB5g5JwxAa6Xog3/5HIqGGYMw47rr4wH1sP+aXc9Q0V+1rXThDsKP7kuI3Nj6DmuN
 QTFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797282366; x=1797887166;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jB6oQ5kmI40uXufmqMZAZN3bKsKB/FRfu3CjOhp4yCc=;
 b=wkw1wR6equTr7Tg9PZgFif4iXpxF0qtIJIEBFko65G5LE2pYlxrKYaGAu++nbdP+DM
 ffnc5bsjqRQDWilifk+uzAJA22VsWjcYS86GVp6wESrHOFOSVdBvw33zjj1IpZG1MC/u
 9hE4bInCwaA/boNGDD+V/DYtwm2kTixNZ/DRqvMMujDj6tbwLFeyiVvp/tfWr3/+EZWE
 usTu9sG9k0Az+u4QHRjWJRsIjm4Aki6PhwSH2oTW9V1FydbTj19INyhZd06U4RXGAWdF
 Khi/aTC/BX0frfKq7+A7OKOPIK+ySb943VxtAKIebTCPeMfP8aizDyNT/RhIuXf0NQ0T
 LwpA==
X-Gm-Message-State: APuU4Z/4mnLRwJq/P4dsAAasucKmQ8jmToZB+LMhgHa+LR466LaJYZ82
 cKhKc/LX81RhrQyaQECbg6fAJv0OjizDLlC5gdT0JkrEL7WdugkuHg+GJXCgGIbALkanhUseZXt
 TL/BSlcuaLET27IwwC5WKhKY5Y1vNGYBLuj7qxWA+JdzA6/QavlGSYvy/9A==
X-Gm-Gg: AZFdTZckwpdi1jOEU5QCmAzJC5/Dmtu5IAQxk7tL4dayauG6X2zhcHLud1DVHDPLqTV
 i6VclXS0+pOZYcwrnd6C1EC12jwM0hG2FA6wJJPBoumv9h1bDFu5PPUzqvZ9n+ag5KHQQVrJUPS
 /7SKtVa1y89Foj0axWK+Xq66HBziI/bZsOfHbZ/Nm+cuqux2Dforw9H3CmmPgG2+wTpIW3rmyRH
 t9oRXcyWgmDni66df2Foo6smnmJdoF1wkMGYhV3Jh5jCcvwQYmMGHcH1VNzeKbktbEjuHbsfku1
 ZkEKdXTTuXJl65O1antiCmG3hMnSI2QGfdjzchARV/hO9NtyT0vlwwB8kISyw9+6g4vEO1OXLNO
 oQGHBIflIH9QsdtWzvXGQoKMMS3nKxF1/rgM3PoETigepc+feqGEo3VRSZ71e4scYNsKIbZLfYX
 ycQqqZ/VTTgmriLNdqrU1idRa44iZ8M99OJ1bWLpEo
X-Received: by 2002:ac8:5702:0:b0:536:6856:f590 with SMTP id
 d75a77b69052e-55eab58c7c6mr144799051cf.18.1797282366308; 
 Mon, 14 Dec 2026 13:06:06 -0800 (PST)
X-Received: by 2002:ac8:5702:0:b0:536:6856:f590 with SMTP id
 d75a77b69052e-55eab58c7c6mr144798651cf.18.1797282365663; 
 Mon, 14 Dec 2026 13:06:05 -0800 (PST)
Received: from [192.168.68.102] (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92423476e56sm999266d6.2.2026.12.14.13.06.03
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 13:06:05 -0800 (PST)
Message-ID: <6c6f27c6-96ed-4fe2-b513-feadbae84045@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 18:06:02 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 34/61] target/riscv/cpu.c: remove cpu->cfg.vlen
To: Peter Maydell <peter.maydell@linaro.org>,
 Alistair Francis <alistair23@gmail.com>
Cc: qemu-devel@nongnu.org, Daniel Henrique Barboza <dbarboza@ventanamicro.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Alistair Francis <alistair.francis@wdc.com>
References: <20240209105813.3590056-1-alistair.francis@wdc.com>
 <20240209105813.3590056-35-alistair.francis@wdc.com>
 <CAFEAcA8RFU+1DE80+QfaTUS+AYN9R1SPDEGF2EnkJZ_6hK9FOw@mail.gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <CAFEAcA8RFU+1DE80+QfaTUS+AYN9R1SPDEGF2EnkJZ_6hK9FOw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4NCBTYWx0ZWRfX0HT4x9LwrMLN
 IG8S76f5eZgQPBQpAZv5RnCvllbRSW1+2SosBZSfS0METI4Tg2iPDffm9tIftB+b7rNaD3i1Ht3
 U7Od/KyQ2S6l0gecq6VXbJXCbJrHhD93rBcriefJYykmRzDip+B+CAc8NKMujuByB/yJwae+Ltp
 WWR0jR2vOXk6nyDJGceB+SiQCnOHjpM05AszOQqoiuJjsQrsNRp5J7L2XYrlLgFxxhLfZwS6ydR
 D4B2xATeXcXP6Il6NTDy2O69AtsTq0I3d6DLpwISK5d9mgXdJs2pXrRXfUMaEhlDsikmXhPSawj
 IelO+34U2Fvm80uNHKg30BvW3SlyIEbEaxfBCkkMBHSAE9aRo4U3F5wb5p9c3/wCX8Oi4OY1N7f
 8/XgsHd94CndCY7XIVyC6J51n0KCOPh/gYd0ITU5noy/0+cjpJAvZTxO9jiRTwwyblavzNnnB2O
 l7wxD6tWI1pHXHU6WCg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4NCBTYWx0ZWRfX8oFDrlunB6RS
 Mx9f4eFh86H8nCInLsdgex+d2o9T6jqoo50TPMlZ4ObVTBa+Kem7Nrhir47vhOYp0r3LaeFewCI
 Exlk8mn6faCnQVIEPc963eHrdu4QCUo=
X-Proofpoint-ORIG-GUID: 1In1Hlg4PH9q_emgOGVzL5Kaevm-7-ob
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b205a3f cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pGLkceISAAAA:8 a=bDdBU3oEAAAA:8 a=KKAkSRfTAAAA:8 a=JF9118EUAAAA:8
 a=z0ufvdbb2NrEZpopkRUA:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
 a=DN7SgORnOiO7RqxRx1GC:22 a=cvBusfyB2V15izCimMoJ:22 a=xVlTc564ipvMDusKsbsT:22
X-Proofpoint-GUID: 1In1Hlg4PH9q_emgOGVzL5Kaevm-7-ob
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140084
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 WEIRD_QUOTING=0.001 autolearn=ham autolearn_force=no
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1,WEIRD_QUOTING autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 11/10/2026 9:08 AM, Peter Maydell wrote:
> On Fri, 9 Feb 2024 at 11:14, Alistair Francis <alistair23@gmail.com> wrote:
>>
>> From: Daniel Henrique Barboza <dbarboza@ventanamicro.com>
>>
>> There is no need to keep both 'vlen' and 'vlenb'. All existing code
>> that requires 'vlen' is retrieving it via 'vlenb << 3'.
>>
>> Signed-off-by: Daniel Henrique Barboza <dbarboza@ventanamicro.com>
>> Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
>> Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
>> Message-ID: <20240122161107.26737-14-dbarboza@ventanamicro.com>
>> Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
> 
> Hi; I was looking at this code while investigating a Coverity
> issue (CID 1467672) and noticed something a little odd:
> 
>> @@ -1816,22 +1815,21 @@ static void prop_vlen_set(Object *obj, Visitor *v, const char *name,
>>           return;
>>       }
> 
> This property setter forbids values that aren't a power of 2:
>      if (!is_power_of_2(value)) {
>          error_setg(errp, "Vector extension VLEN must be power of 2");
>          return;
>      }
> and that implicitly includes ruling out 0. But...
> 
>> -    if (value != cpu->cfg.vlen && riscv_cpu_is_vendor(obj)) {
>> +    if (value != cpu->cfg.vlenb && riscv_cpu_is_vendor(obj)) {
>>           cpu_set_prop_err(cpu, name, errp);
>>           error_append_hint(errp, "Current '%s' val: %u\n",
>> -                          name, cpu->cfg.vlen);
>> +                          name, cpu->cfg.vlenb << 3);
>>           return;
>>       }
>>
>>       cpu_option_add_user_setting(name, value);
>> -    cpu->cfg.vlen = value;
>>       cpu->cfg.vlenb = value >> 3;
> 
> ...here we shift the user-provided value right by 3 without checking
> that it's still non-zero. So the user can pass '2', for example, and
> get past the validity check and set cfg.vlenb to 0 anyway.
> 
>> diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
>> index b580b83f9a..5618769a00 100644
>> --- a/target/riscv/tcg/tcg-cpu.c
>> +++ b/target/riscv/tcg/tcg-cpu.c
>> @@ -298,7 +298,9 @@ static void riscv_cpu_validate_misa_mxl(RISCVCPU *cpu, Error **errp)
>>   static void riscv_cpu_validate_v(CPURISCVState *env, RISCVCPUConfig *cfg,
>>                                    Error **errp)
>>   {
>> -    if (cfg->vlen > RV_VLEN_MAX || cfg->vlen < 128) {
>> +    uint32_t vlen = cfg->vlenb << 3;
>> +
>> +    if (vlen > RV_VLEN_MAX || vlen < 128) {
>>           error_setg(errp,
>>                      "Vector extension implementation only supports VLEN "
>>                      "in the range [128, %d]", RV_VLEN_MAX);
> 
> Here it looks like we will catch the 0 later, but it seems inconsistent
> to do half the property validity check in the setter function and
> then half of it later on in realize. Plus the property and its setter
> are present in the base class, but we only do the realize-time validity
> checks for TCG.

For KVM the check is done in riscv_kvm_cpu_finalize_features().  It is a very simple
check given that, for now, KVM does not allow vlen/vlenb to be set to a different
value.

As for TCG, the reason why we're doing validation in realize() is because the minimal
value for vlen varies with the enabled extensions (can be 32, 64 or 128).  We can't do
this check in the setter because there's no guarantee that the user won't disable/enable
stuff right after it, invalidating the range check done in the callback.

To avoid Coverity flagging the "value >> 3" as an UB we can do a check using the minimal
value we're sure the option must have, i.e. 32.  This will promote situations where
the callback claims "vlen must be at least 32", the user set it to 32, then the user gets
another error saying "vlen must be at least 128".  With a good error message in the callback,
e.g. we error out if value < 32 and then:

"Minimal vlen values: 128 (v=on), 64 (zve64x=on) or 32 (zve32x=on)"

Users might be ok with it.

Another alternative is to carry the non-shifted value in cpu->cfg.vlenb and handle all
validation later during TCG realize.  We have ways of knowing if the user set this property
in the command line and, in this case, we would handle the ">> 3" rshift along with the
appropriate range validation.  This yields a better user experience because we won't make
guesses about the range, and will make Coverity happy.  However we'll have to deal with
cpu->cfg.vlenb carrying a non-shifted value until realize if the user sets vlen.  There's a
good potential for """fun""" debug sessions if the developer is not aware of this behavior.

To be honest I would rather live with the first alternative since the corner case is niche
and with a good error message we can be less annoying.  I don't hate option 2 though, so let
me know what you think.


Cheers,
Daniel




> 
> (The Coverity issue is in code that implicitly is relying on
> cfg->vlenb being non-zero, because it passes it to ctzl() to get
> a shift count, so vlenb == 0 would be UB. I'm going to mark it
> a false positive because we do still sanitize vlenb in the
> TCG realize function.)
> 
> thanks
> -- PMM
> 


