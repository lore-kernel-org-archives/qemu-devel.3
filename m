Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 619C9606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 20:33:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RFKULQnb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Leut521G
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbkpM-0000Oo-98; Thu, 10 Dec 2026 15:33:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbkpK-0000OX-L1
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 15:33:18 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbkpI-0005yo-Sd
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 15:33:18 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAJki0H1779829
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 20:33:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 t3zDIsnQ7G5cEUPcie0qP3xS2x+yWtdLxeW0+x3sJ1k=; b=RFKULQnbzBjLd3Eg
 hf8orlgJODFiO04bF4jILj1xHeKPQ7tZNalJuijkrfyfURA0SQRZ02ZKpi7it9rM
 vO03VkE0QSbnlXg0njdzzuSplT/v/lDdVAfR6gToh7i1iq1p9/1bBm1V5u55wIqt
 ncoMAsK4PzQgVur019cRBjtmoPtCZ8l58c/ycQhFqYzXSjyjm/vI0lOME4r2vN0g
 T32hGwLaZDYZRm3qjf0i8pMieCTerfmOunfKfQrEkNx9tdKwVT4MaNYYgtwXxtV3
 WuPIhmWyhKQxSnNhz4iCmaxIBN82z3t0wSl/dubScZ1p6qdvPs8w2OEbBwMwxwOm
 b4r2qQ==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hd87ag-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 20:33:14 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-1b5cd84292dso103926c88.0
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 12:33:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796934794; x=1797539594; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=t3zDIsnQ7G5cEUPcie0qP3xS2x+yWtdLxeW0+x3sJ1k=;
 b=Leut521Grh4CTAYDTL5TndAYVyFaP9QPXz4sZYGFHRPK5ukaoElB+2XRPrFnxoH+pm
 HtQ1ex5HJJuE/62kWjn2RRBTXzD9f0Q3AMRRrEyQt35WxwX5qEBCGpNCO6907+ZT5Xie
 q8//uR3BLTJTAxZMG2Af9OF/iosGk188vkItjDVSubrok8xDVYJafrjc1U/ayhsz/oMB
 28KlC3EQxyGnvdEeOyBMpYMVPhNEKtO197N7Y51Xl+mn/pocdZm0tXQOo8MEfO71jr9n
 TsxIKd0K9Sr7qOfJ5UNAr+3oeqe0FCRn/nemfsBw5TLW/4VIl97G8ycbEhzlKqJlr/bC
 m0FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796934794; x=1797539594;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=t3zDIsnQ7G5cEUPcie0qP3xS2x+yWtdLxeW0+x3sJ1k=;
 b=oXjgtpFnZIM/MAcwfP+RdXy2cKblmin8ebim7JwX5lIefxsVjbc3HJmTXIeWSi0c7P
 nUPRxPFMdTfYxcBFwqJwP/kijdH6mqh/rFV8IX+MzKAHkRWrUKDwcNT47nWBaiXm9TcU
 OuMNiuxcJ/5zHSbRC1OIb9S+qRM7L4HPCiNvOjlQ2vhozhlxMi3ZYRiCKQR3+SvsYTSu
 AvmVobsKzr9u+f9aILWWcOc3JxiX2UOJw2KZjXODbxgQP2P9qeyaFb2BmF7yOAjOJzCx
 CiwzbhVJ5By2Ck39Ue2Xb2Dic73Dig5UvgbNRn/xSOJmYdmAgr+nfs/oPD+jHjSA2dg6
 xMWg==
X-Forwarded-Encrypted: i=1;
 AL+hErFIUWcIWwm+mKPdollVqcFL0e45gGzhnpELssb0FLZSqlB/q6AxsFSr/EKDHnQK2xmwNIU0Fi2l5kLh@nongnu.org
X-Gm-Message-State: APuU4Z860AMCzObdw4Qf7IW+c+aspqNsEIphXo2ehBgaE9Hr+ETG8SPN
 +rY37J6Hn5uPIr9rQM9AmRhGzBduX+R57DTcoWhGeakaNC0ZgJcCiXrJReKd89HjTbA5bAvRGXY
 /uZc2oHFoIOvX/Q9Ij9lHW3Q5Hc57XnoqPuqKRzSpeoYR364Z7woZ/G65lQ==
X-Gm-Gg: AZFdTZfPS7XGJkK3dkhzBYssFHhzNsRcAhvZYcwTYLKPGW1nSZ3wDgyd7uFldTca+Db
 QJovqileEH4UFoMZTWIsrW9aYTO1vnkFCVe9I5OwhAbR8Z2+BRouebGG7Um3IIUYd5Jvc4Wm2Kc
 s9yqOyCKJt1k9BFBCOfgun0vUnScFRrLOuA7J1KO+s6gmP4bjXVrUfDOVWJ4e/J6yRACIh5gfnF
 vdpTLlt3Z3d/GjTuF/pYoVAVk1siyePym1r1O4r0Hsa0FxCCgrSiXHvEcY3FVRQh2k0tX5oty9e
 9Z1umdObwOzeRyg4I1nhHoeOvArJYwcV/9BX3QWeIK/ED3EBVxcquey3HDyTrQVIXHTn62kuZhf
 et6C3JjqKR896BnYWaFhxwH02l9LUCYegISY2Tm6zXakF4aWDwH8ja4MM8a3omGkVHGb4ILtuoM
 yBLb0tTk66LBrXkt/jgorVzPUEUaRBBdLVEPD6tf+cMPA=
X-Received: by 2002:a05:7023:a56:20b0:1ab:cbd0:1c96 with SMTP id
 a92af1059eb24-1b61665e93emr23963c88.4.1796934793586; 
 Thu, 10 Dec 2026 12:33:13 -0800 (PST)
X-Received: by 2002:a05:7023:a56:20b0:1ab:cbd0:1c96 with SMTP id
 a92af1059eb24-1b61665e93emr23946c88.4.1796934792955; 
 Thu, 10 Dec 2026 12:33:12 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b6166463ecsm67615c88.2.2026.12.10.12.33.12
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 12:33:12 -0800 (PST)
Message-ID: <64121347-bfe7-4cf6-95a9-e2784976db10@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:33:11 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] tests/tcg/plugins: fix dangling key and free records
 in insn plugin
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, qemu-devel@nongnu.org
Cc: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Alexandre Iooss <erdnaxe@crans.org>
References: <20261210125145.181671-1-liguangshuo@mail.sdu.edu.cn>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261210125145.181671-1-liguangshuo@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: C6bIHj1OtngBRXLxgiqsfoKV8c_7Fk6s
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1b0c8a cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=_5brbPU1yn8dVGapoY8A:9 a=QEXdDO2ut3YA:10 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-ORIG-GUID: C6bIHj1OtngBRXLxgiqsfoKV8c_7Fk6s
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA4MSBTYWx0ZWRfX0GfnbZ5hYsg4
 zVtvns55jY25miIt9RF6GBf3ux74k9oxnXzogUeQdmTS2jiSqiqPhYEbLXkkg2dfZPR5lzhS46v
 nGIDDMqtcuCdU/ZhWGgzpJKBkhKKnDMgvTkyKcniw5L71ddXX7R5eUiNcyzYgom3BSHkybY7AyM
 pcSsdQs1E1Ni9E8B25Bd+It2MXd1uNzFeyhJofh707FsnqYjlNrFwu02sC0HRpq4U/I0y4r0QAA
 DbAuabxyVQ5Ahgzqxh/edVyQrFSO+tY1/ury93EAeyNKLHUlNZmERk1ooZnJf2wX+udxW87g7WL
 0wAtpTgcL0ukM0b7pcBixlEJ0x1+vlS1KIaSQ1MQZW+dMckLMs2xImbXsFvapjllrPnYzMUu7RO
 3ujP4phV0PovUIJlLEO8mg9/ZAUXOyvgZjNVLls7d9RDB8e+eouxhLGbjI0rPGwMAEal5DuRH9+
 gpJ3ULn1JpMhEkGUtXg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA4MSBTYWx0ZWRfX8k0047OjQEYX
 199Q6W3ZgaV+d9WmTq+uoq7EYUx/61vISyr4t27OM3mh2ByYeCDaMocT37pKK1e0dxeEwY9JZaN
 vsE0TtFVArXtHcbaKT9FRDxBkvs71aY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100081
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Guangshuo,

On 12/10/2026 4:51 AM, Guangshuo Li wrote:
> In get_insn_record(), 'str_hash' is declared with g_autofree and passed
> directly as the key to g_hash_table_insert(match_insn_records, ...),
> where 'match_insn_records' stores the raw key pointer without copying
> it. When get_insn_record() returns, g_autofree frees 'str_hash', leaving
> a dangling key pointer in 'match_insn_records' for subsequent lookups.
> 
> Steal 'str_hash' via g_steal_pointer() when inserting a new record, and
> initialize 'match_insn_records' with key and value destroy callbacks so
> both keys and Instruction records are freed on TB cache flush (via
> qemu_plugin_register_flush_cb()) and in plugin_exit().
> 
> Fixes: ee3878bda105 ("test/plugins: preserve the instruction record over translations")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
> v2:
> - Free keys and Instruction records in match_insn_records on TB flush
>   (via qemu_plugin_register_flush_cb) and in plugin_exit() (Pierrick).
> 
>  tests/tcg/plugins/insn.c | 27 +++++++++++++++++++++------
>  1 file changed, 21 insertions(+), 6 deletions(-)
> 
> diff --git a/tests/tcg/plugins/insn.c b/tests/tcg/plugins/insn.c
> index 4ab30d6df8..de302f24b3 100644
> --- a/tests/tcg/plugins/insn.c
> +++ b/tests/tcg/plugins/insn.c
> @@ -47,6 +47,13 @@ typedef struct {
>  static GHashTable *match_insn_records;
>  static GMutex match_hash_lock;
>  
> +static void free_insn_record(gpointer data)
> +{
> +    Instruction *rec = data;
> +
> +    g_free(rec->disas);
> +    g_free(rec);
> +}
>  
>  static Instruction * get_insn_record(const char *disas, uint64_t vaddr, Match *m)
>  {
> @@ -55,10 +62,6 @@ static Instruction * get_insn_record(const char *disas, uint64_t vaddr, Match *m
>  
>      g_mutex_lock(&match_hash_lock);
>  
> -    if (!match_insn_records) {
> -        match_insn_records = g_hash_table_new(g_str_hash, g_str_equal);
> -    }
> -
>      record = g_hash_table_lookup(match_insn_records, str_hash);
>  
>      if (!record) {
> @@ -69,7 +72,8 @@ static Instruction * get_insn_record(const char *disas, uint64_t vaddr, Match *m
>          record->vaddr = vaddr;
>          record->match = m;
>  
> -        g_hash_table_insert(match_insn_records, str_hash, record);
> +        g_hash_table_insert(match_insn_records,
> +                            g_steal_pointer(&str_hash), record);
>  
>          g_string_prepend(ts, "Created record for: ");
>          g_string_append(ts, "\n");
> @@ -242,12 +246,20 @@ static void plugin_exit(void *p)
>          qemu_plugin_scoreboard_free(m->counts);
>      }
>  
> +    g_hash_table_destroy(match_insn_records);
>      g_mutex_unlock(&match_hash_lock);
>  
>      g_array_free(matches, TRUE);
>      g_array_free(sizes, TRUE);
>  }
>  
> +static void plugin_flush(void *p)
> +{
> +    g_mutex_lock(&match_hash_lock);
> +    g_hash_table_remove_all(match_insn_records);
> +    g_mutex_unlock(&match_hash_lock);
> +}
> +
> 

My previous review omitted an important detail: we can't clean the table
on flush, since we would lose all the entries saved until here.
So in the end, the report will only report matches since last flush,
which is not what we want.

The right thing is to keep everything in this version, but drop the
plugin_flush callback completely.
Sorry about this. Would that be possible to send a final v3?

>  /* Add a match to the array of matches */
>  static void parse_match(char *match)
> @@ -294,10 +306,13 @@ QEMU_PLUGIN_EXPORT int qemu_plugin_install(qemu_plugin_id_t id,
>  
>      insn_count = qemu_plugin_scoreboard_u64(
>          qemu_plugin_scoreboard_new(sizeof(uint64_t)));
> +    match_insn_records = g_hash_table_new_full(g_str_hash, g_str_equal,
> +                                               g_free, free_insn_record);
>  
> -    /* Register init, translation block and exit callbacks */
> +    /* Register init, translation block, flush and exit callbacks */
>      qemu_plugin_register_vcpu_init_cb(id, vcpu_init, NULL);
>      qemu_plugin_register_vcpu_tb_trans_cb(id, vcpu_tb_trans, NULL);
> +    qemu_plugin_register_flush_cb(id, plugin_flush, NULL);
>      qemu_plugin_register_atexit_cb(id, plugin_exit, NULL);
>      return 0;
>  }

Thanks,
Pierrick

