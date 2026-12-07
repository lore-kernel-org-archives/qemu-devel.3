Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 650DA606A333
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:13:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DVVeHB0x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RbW0VE1P
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xadCo-0003m8-C9; Mon, 07 Dec 2026 13:12:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xadCh-0003l2-HD
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 13:12:47 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xadCd-0004g2-Qv
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 13:12:46 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7GVAsa3864636
 for <qemu-devel@nongnu.org>; Mon, 7 Dec 2026 18:12:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Ppcn8AqvWQtEd/9InpZ3ZyTwSlpRNQHxiOLQuT2uX+k=; b=DVVeHB0xAQ4KaCc3
 n8is1HwtSruRMvkOU1d4TGcgnOLsMjcH2UUe6vu84V/gw/0suOEJm3AdkLt8TorT
 ccqkcIqwBz2kfZxErV+O7U19hcGMw/IocfYUjleE8p7gh78giWD2ms3g1fkHUCh2
 v5w+UqsPdzs0jVXbko1H5k+0you9EByEcoqdyPvW94HbeUQlG3gepDVME4YObDRR
 /DkYDrTZLksvTw1DpihMYh4A3B9tbEK+mlrOv7QElXFgRJC4nofanRx3KuU4x/uA
 5HeWlQ2eyPbFdzU10F0Tx7ys8KqrstnraPS4euUB3jRK99XQWce/ud3fj35A43FR
 8XID3Q==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduayhymk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 18:12:39 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id
 d9443c01a7336-2edd25534afso34419895ad.2
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 10:12:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796667159; x=1797271959; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ppcn8AqvWQtEd/9InpZ3ZyTwSlpRNQHxiOLQuT2uX+k=;
 b=RbW0VE1PE//vdiDVhkA0Q0kSm7q1np+kCEHw1AdNvwtKDUECs70fzTX/Lmaap4cf4P
 IJyTbHt1aHQsRlPurWT9s8dezwEgNWfDdVHOS2ctjzrCac0cQ99RVBod9w7YJKBcNgK5
 CtScvTwj0tq2eG3Z6fXYBqDnoQPnAA4PGy3ggrVx2942bbbisEqahCgZmroUH1NynTaQ
 qwH9vt30znB4mSI5XP+NubQfW0EXf4L1MXETUbSxnBNk4RDh0YHSawkJUeRVY8Q0xFeo
 YfcMCm8Y9lNsWJryoAmiMXzYG+MS+qtOqC856547eMXbDlqQWvbKsjUi7Xz256XE8aD9
 9Jzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796667159; x=1797271959;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ppcn8AqvWQtEd/9InpZ3ZyTwSlpRNQHxiOLQuT2uX+k=;
 b=FSF+QAkLj/3j0DNzKi3NR+F8scU/vM0k6OMd0mUKsc1Zv0zazWjd/99Zeie+6z/bUq
 emcHUwBCkDNQ6xyXHw4eKY2/NzW0+baLSyBXdzXxRB7BDx8r5Az6I/ZzkW+zM7XPoNvv
 ad3i//oC3qXlGN92OLNKPs9Nz6WygZu6MD2msFKr4iZKXKIo8F888Y6v/QhgpCkzAoRZ
 zhU97mhU9dkzn23fSx2cj5vzf5/GQAJHKHWMoN27XSHSJXSG20f1x/Dro29Hr1BS5/KA
 dFyxzWEY17UUi/AkRYcqbkI4Bt6td0vf0EWDuc3QUK9+NB3YPq+eX9uM/sLY3oKpPuma
 /giQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF6lUwMiNi9EVJiRzxCIPmNYYTfsONe3yv/QimuQr6Dahc4ToCOlPShlal4pb+jQeCAkefqbWWcOWwy@nongnu.org
X-Gm-Message-State: AB4q+uGwce2Aq72XnZEByCpaUvxj8naMC3O1Ck73ztdooIl6nPNHGSHe
 iGOzYEW0NXf7GlG4UbbN/ZrUWSX2/rZxXp2wtZ78ixyGEBqz2dzqzJDgERsHdv/4l2wabY+2dZA
 sOR/VWN+hbtS4bO9GRw9zGvziuocI0JRmYmmGkGFspXYDqbCA7/ZErzRMdQ==
X-Gm-Gg: AZFdTZdXab0Lok3YpU6/ylbRY1leQrg8LxdR01z2wz70cAwu7BTHQIw/tn6iKcFEgta
 NKOkvf7HbggbLrev5iUTdLTl5Gvd62olKtB7W1D+krZJ8qnzwEUsqpETShyu2Qpm9iIdcT0kioO
 hnq0wYosA9ckbpBtLOCgYC9D14E+2tHjxhiuxmVXT13O7V1zTyyO9esLqTeF7aV19aytcNsBw07
 jDxj1w2lVrYimD0IgXau9y5rrLWk0JDDxt3WxsviJ/cecTF4/8yx/EwXU0aOk8UsDqSdbwhehSj
 VF5e7a/LJbTiKJZ8lfgJsVcHe4ghge3fDhQr255S19bty/4X4Mmi2ES5fKpQXw96jL9KcXxkqyo
 VoRK2u9H7FcuSxkzK6LWGbAGlysMid2vJsluCd9+FofewA8CezDteZI5QLe+yTef1zaoUd1N2lO
 gCZKlq3DaR
X-Received: by 2002:a17:902:f54e:b0:2df:90d4:7847 with SMTP id
 d9443c01a7336-2f1ba195feemr105057865ad.35.1796667158937; 
 Mon, 07 Dec 2026 10:12:38 -0800 (PST)
X-Received: by 2002:a17:902:f54e:b0:2df:90d4:7847 with SMTP id
 d9443c01a7336-2f1ba195feemr105057625ad.35.1796667158482; 
 Mon, 07 Dec 2026 10:12:38 -0800 (PST)
Received: from [192.168.68.101] ([152.250.131.216])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b791c186sm53882665ad.31.2026.12.07.10.12.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 10:12:38 -0800 (PST)
Message-ID: <60b4e917-a466-4cb7-8b27-bc4011aada93@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 15:12:33 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] tests/tcg/riscv64: use rva23u64 cpu for some tests
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Weiwei Li <liwei1518@gmail.com>
References: <20261207163459.2142275-1-pierrick.bouvier@oss.qualcomm.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261207163459.2142275-1-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MiBTYWx0ZWRfXxkNf8OHs/gTi
 KmUzvAND8kAb2Yqg51+rXx3LKRLKDcINvoiPMRu5XwkNwuuonVR0vZRXtUxYTLlu7p7ZUR1C6UN
 0J3cYhlgykfctrtvLQtrotMeFOV30WjWYBl5esJ9gv4A2sUo+UGU1rZsF1K38oAckb8KestkujZ
 j866EXs6knVaBDgbStNGZqxGlkgiCP6I3vyFc9OMAfi7nBoIl/jj3pkwH5fA87PsD4uOTyiWv8A
 w6cDEB3rmxKI1dfviK+V3VUhyVWY7P9Gp2ChJIqFbzsGkkG35wMfwXKVpOhzoQx3l8js4XyWtCx
 6iBZcq0fNV9599/OsHVJh4Bs9Xsqu15Kgp7j4impY2mOBCDsGXQRmzJlsKsBXBfpKZJwoXZw7ZV
 2sGEhwxdpp+neHZq+aA9GYolIWzmZB2G7p1oKmSVKlblxg+YjLfuW67Cf/eLc86qxBksYE9FoYt
 G8/9y8px0+YMh1RZ/Dg==
X-Proofpoint-GUID: l_0qaik1cU-9gs1XAImNa5xuxJfkHvLy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MiBTYWx0ZWRfX3dpwego0PtHH
 v9W3nrJ+13Io/lMjL4eN0tL5YFCyxnaegORo8uMjjwhD98Ud70zT8xOHobBoZzAqT3mTNA+41w2
 8n9Ii9Owdxhz5cT5AZWQorEJVTfrKWo=
X-Proofpoint-ORIG-GUID: l_0qaik1cU-9gs1XAImNa5xuxJfkHvLy
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16f717 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=wX2dV7Am6Ph+F2OxIKrMVQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=WrrqZC9mzpdGQol1hsYA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070062
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/7/2026 1:34 PM, Pierrick Bouvier wrote:
> Recent riscv64 toolchains, like gcc 15.2 from Ubuntu 26.04 or Debian
> testing, ship a libc targeting RVA23. Tests statically linked against
> it are killed by SIGILL when they run on a plain rv64 cpu, which lacks
> some of the RVA23 extensions.
> 
> Use the rva23u64 cpu instead.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4473
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4474
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   tests/tcg/riscv64/meson.build | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/tests/tcg/riscv64/meson.build b/tests/tcg/riscv64/meson.build
> index 0766f4e3ff0..68157aceec5 100644
> --- a/tests/tcg/riscv64/meson.build
> +++ b/tests/tcg/riscv64/meson.build
> @@ -7,11 +7,11 @@ tests += tcg_tests['multiarch-linux-user']['tests']
>   
>   tests += {
>     'noexec.c': {},
> -  'test-aes.c': {'qemu_args': ['-cpu', 'rv64,zk=on']},
> +  'test-aes.c': {'qemu_args': ['-cpu', 'rva23u64,zk=on']},
>     'test-div.c': {},
>     'test-fcvtmod.c': {
>       'cflags': ['-march=rv64imafdc'],
> -    'qemu_args': ['-cpu', 'rv64,d=true,zfa=true'],
> +    'qemu_args': ['-cpu', 'rva23u64'],
>     },
>     'test-noc.S': {
>       'cflags': ['-nostdlib'],


