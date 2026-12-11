Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7836606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FangcreR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BrfZ3J4R
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc4NE-00046M-C7; Fri, 11 Dec 2026 12:25:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xc4NC-00045B-F5
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 12:25:34 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xc4NA-00059E-M0
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 12:25:33 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBGuTWr297937
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 17:25:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 JD8Ch7lshWTVQ8x0MLJ7QQXukhonzxrvxZft6ICHU/Q=; b=FangcreRkEbr+ixh
 i7ri3PZFA0nspD15hbnX3bhZf+kZkW51cv5bmLPz8fg8p35c36Fv8pV8T+Uq/Q3Z
 DQtfim7Q/tQtal1mPaGU1YtgnNzfY+meRl6VP1a2xxns9htUKQlEYcQAKMo6CUda
 94dUhJobMa1+8Uc+3xfgCogONZfpNgNMEXDB+Q8Q8Ih3EKw7TWKMH6FYDB5705rh
 noIetq8g0LwIPkCvQB39of27KZx/z0eFhxN82DtrL8ZT2GWkAW9dPup2czVnEx8j
 SfP7KsONNHCKoqy1/qrFn0o8YjQ9RTrRvS6/TQ+8hJficQVAJwkRg5j5l19eAxz6
 VNdSbg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbbq5k-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 17:25:30 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-1b5fdc87a7eso1126255c88.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 09:25:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797009930; x=1797614730; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=JD8Ch7lshWTVQ8x0MLJ7QQXukhonzxrvxZft6ICHU/Q=;
 b=BrfZ3J4RRBMaS/KMHVUTvrhUdpu3pOZtrBb9yQ57T16h6S4zKOzsecBeixbIXPN1r6
 eL7E8DXKmAoQVMhgvsSLV5HfI0kFIU5jSI8PH0j/0InpWZuLPsVUmXcyz4Ipm+xa7+vk
 1z0IFEzz/KWH68SB6jwpTGsRbHtvEKFAuZQBTMl9Y1dAMl9JlqRSzSntsJAP+iZIUUEz
 dt/bKleYk7Lz9G0nYv89qVoPKfJyYix0mRb9fFWOq0T7m3hH0d6ZSwkwIBM6oIh9Iefj
 WOyjUrTZAPZ1ZzBzNx5yVqdAOzZ65sjptPx434wD6T75q+Ywx1vFHFg+6ziLLTZKLNPx
 tJ5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797009930; x=1797614730;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JD8Ch7lshWTVQ8x0MLJ7QQXukhonzxrvxZft6ICHU/Q=;
 b=PNUp5yrgt+q28NcvcJrMVeWfLWpHyNrBrck2Af9L1YG/6V0p6kvWw40TGeBlx3JoCL
 oWizmtqA3NE0fADegYimrRS6wsOKjfQgq5Mq8AYnMozKzJD5l3tUjUEIm0ZFN2XDAXSi
 X7dQZZlKVtTwhR+mDZ5kmHl1G3GNoDRNXCu5zhgxm3ve89p37hS6ipX5FAbH75BXJjJd
 kEQDSXG105PxR5njzfpcEuutzpOu7+JzMnrbJaCGxclKBw0lDxkfn16xEPwW73VAt+u9
 f/Mw9IMQ89O73g8mmlYCV9eQYpi/wGiz2KXkjHVVhlYNFLGJMUm+P2cGwjxekLSe82e1
 x0pw==
X-Forwarded-Encrypted: i=1;
 AL+hErH++bF7Mr62U6vElCzwk9wh2ExwvRBMFekM+Qlw1VzE9UfDzVovwEaCna8gxrpD4XhEs1NgrCUiebBb@nongnu.org
X-Gm-Message-State: APuU4Z9QIqvGW0bpL3jeYoMmXHZy8RigRX+pQFib9Q7R0DzSQLQz32Af
 xnz1HrBSqi4sjitXKOFvt/g8PqoHCCIl31vreHs360o+iZUytYz49JEDDeiacmSRXkE4RBlSMrT
 5DD4GUKDPLD9p4wm/TlTnrg+BVPV2innyRstcPKoknJmFMvXGylh14Zm9gA==
X-Gm-Gg: AZFdTZdY/niYbsuW8wEkcMQKi7Z/bFAUTbXA0E2MNWUfvJLphBCmZu5zeXu47mfRUlV
 JO69Ud85w1GLXnqldAcHyGBeUemp6vE8CRpSfkJFh/dB8xpLsCIMV/2vMxY3boPygJVrfblhi++
 rmdBu6+pxYKYEIb1pcIuvif6DOnRTITbKzbguJQoq77Ru6V7BDZQdVhB5RhVv3g4HNB5exforq2
 IyAIqqme0ssrVcazqmT3KOpSsND8imgl8fWgs4WbCOH15NW6dYroNx9OcvocL2PY57vs/pXLdxu
 IUoLyBnDYwGGekK46GTrjhtmwYEklvT5NG79SgtccsWtA/gB/NWqAASpzC5IMtWL1CjEpeKzNFC
 JwR3Hl7ahVwS6bLbvJp5F8Ax9t7MmJpZ1qWZDMa52h480yDBHN4UGQjQA9n6jLjbfK1oTmEDOqn
 MgiFSotaCPrHkwXGcM+StzfHdekrcOF6veEJOy2nV1tBg=
X-Received: by 2002:a05:701a:ccc9:10b0:1b5:f642:c9b9 with SMTP id
 a92af1059eb24-1b614db9e9amr2485923c88.17.1797009930054; 
 Fri, 11 Dec 2026 09:25:30 -0800 (PST)
X-Received: by 2002:a05:701a:ccc9:10b0:1b5:f642:c9b9 with SMTP id
 a92af1059eb24-1b614db9e9amr2485897c88.17.1797009929291; 
 Fri, 11 Dec 2026 09:25:29 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b618c276c1sm7482210c88.9.2026.12.11.09.25.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 09:25:28 -0800 (PST)
Message-ID: <735c9c9f-86c4-44ec-af71-b0e85e1af86f@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 09:25:27 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 03/48] qom: define an Aliased interface
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 qemu-devel@nongnu.org
Cc: Yonggang Luo <luoyonggang@gmail.com>,
 Markus Armbruster <armbru@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
References: <20261211124026.1712681-1-berrange@redhat.com>
 <20261211124026.1712681-4-berrange@redhat.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261211124026.1712681-4-berrange@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: Acty4St28my3IdEr-Em9W2nYeqdQrSxw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2OSBTYWx0ZWRfX4eFGCPbwfxxY
 Y+2oFpDb1zds7yr7hnYetr/rPyJ61r9ePDc5+JzsHV3GYNJwjcWwBdpjXARDkp7cw1wQMaTJkhs
 sR7intuPrKKKYBZ/Bfeb5dqCAXbjeViwMM1DKz1DwRPVK/yRp4pmS6/qtf7qBk408QO0FLuHcfX
 E9lw7b+tlFouC+fpgxF/AhKhaD+xnX51z9K350tTkGZFr7NlUWQV94ZKpDbrO6I+c5EDsSIs6uH
 lnG1In9tC+EF0Buy/oLrL+M1dG7gxDAi9h9oFzcBY87ceyqwBxGdJjq5hHupBUgFKbL2LmOBraV
 xWgTJBcoyuZP+zwqfKeqrmg27QKMViqrBwSu/onCc5KqkSczFb/i/V7AhmbDLz1gX33oeLOgt9o
 PZC+gaOAoxM+a5fMQPQDmgACxUZSAWJSXoRRL20b1hltrs6sCJRVduGnhh+ySLituxYvMRX1orX
 q5bSK+6HkB9ypAj0yQA==
X-Proofpoint-GUID: Acty4St28my3IdEr-Em9W2nYeqdQrSxw
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1c320a cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=20KFwNOVAAAA:8 a=EUspDBNiAAAA:8 a=ALrXCr9kkYakbQaum6sA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2OSBTYWx0ZWRfX6UFt/pzGJVrP
 wPJR29jjItlPHR7EwrtWTacMP5ql3xWWjBtUqH2s6T47VAyNpNnSjoXFcoa9Zz4Urj5vkpuO7x8
 myNHBAuS0LFoF9DQIYaxL/HBb3GUv5s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110069
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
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

On 12/11/2026 4:39 AM, Daniel P. Berrangé wrote:
> All QOM types must have a globally unique typename, however, for
> user convenience, some might also want to have aliases which are
> permitted to be ambiguous. Define an "Aliased" interface which
> can be implemented by types which want to support aliases.
> 
> When resolving an alias, if there are multiple QOM types with a
> matching alias this is considered an error. Ambiguity can be
> resolved by matching system state, with the selected target
> being the currently implemented filter.
> 
> Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> ---
>  include/qom/object_interfaces.h | 77 +++++++++++++++++++++++++++++++++
>  qom/object_interfaces.c         | 57 ++++++++++++++++++++++++
>  2 files changed, 134 insertions(+)
> 

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

