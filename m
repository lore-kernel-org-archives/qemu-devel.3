Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 502B5606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 22:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X7h1P7mA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a72hc5mk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYsae-0002yY-E6; Wed, 02 Dec 2026 17:14:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYsac-0002wy-Oa
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 17:14:15 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYsaa-0003gS-GT
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 17:14:13 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2LGtLM1854414
 for <qemu-devel@nongnu.org>; Wed, 2 Dec 2026 22:14:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 qoP6ClHGQrhCkRVDSW2m1CWQK3ZzkxgTdGKOf38Fr9Y=; b=X7h1P7mA4YolmYCQ
 pzqLHFScyJttfu7hZajkAN9qYGYYzsIYe6TFUtwvjHcm0Yq5aRw39P6hSEzn1M/7
 0nRMOJ2o5ENtzjxcyodWHQcjhP0K/AYMs2jxE1pPsDIjFbBh05batN2Jqfa+qBLu
 zYqrmXOmbLAwAjNDbt9oiKWb7N7RLL96boL4wg/j4ovrA+htQ7ulSj14uWG+FLrZ
 tH/DUzN71iEYJTTCJqixnjGSxgKAod0sis6UMe2QXg6DLh4s1lR5paxVysi62Iqc
 dmxjvW+fu8KjCwCbK0CZawMyrj2I+rrmiqZ7mL/LL6jBTgaZP9sRMpXjPAZsa4k5
 HNMEsA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahwjtn8r-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 22:14:10 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-375bac6bd21so379201eec.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 14:14:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796249650; x=1796854450; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=qoP6ClHGQrhCkRVDSW2m1CWQK3ZzkxgTdGKOf38Fr9Y=;
 b=a72hc5mkcz/sFUh9Ha0skTx42oa23pftLT0qT3tsn48u1IYaYr4qTaSR+jBL8I9Drn
 XQzCQy3ZM/f+znZaSWJHt85LnpQdQ+0eHi9kH1AtoNK2+gb/TpaSNpySTCoos+Hnqn0l
 ICNqmfMXK+qk0lFmae0cRCCMNObNQE9r/gTz6Ja3PqcG+zXA6rVJMQFFhjRQuSx9PbVm
 lfmYTG3uihaC+mwXEFEVyUr+1TmONf3jk9d2vOjFkOYCgYfDSVjgg6FH1lTH2FLeSZIh
 RfNJps22v6yR27oARiukxvZgq/i8QH7sFYEkwUegNauG8xJzQZ9iSfbzX4h0re3ZNz7i
 E9Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796249650; x=1796854450;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=qoP6ClHGQrhCkRVDSW2m1CWQK3ZzkxgTdGKOf38Fr9Y=;
 b=k5m2sN58cJeVNE8j/uwvtrMqYGBya2fPhe1eynX/luhYBjGWRTSlUzWyFbFnZ1y/Vs
 b3KZps8QwaCyDeFugN0Xgntd67w2Zt2iZqO0yuZ4gSXN8D0SiqQ2eil+ltD3I/Yc3Sz+
 nwyPWQdrfQFSxo2oF00YJRJoz1kHfQbfYCBZVqva3Pi+JEnSYVBqnhxhQt0GX9jC+1Ck
 cjDkMa/7/OAbucqQ236lZMP/z75VZjPbRq6yxhCsnRV27ls4BCsqxvt6DYZNoLi1KEgV
 OeuqoZ/OCKLENgJT/yLXNWMZnh1D2CQ7Cn7peHRaeLtpweW66Zf+BlAS/Kn8XkI5oFIW
 hYWg==
X-Forwarded-Encrypted: i=1;
 AL+hErGjmg8XpyLFCVRnJ1P1h30QMwWSUeVIKHLZEvi/Vaa/+5Jii5GVhXtceyGynj5MpygRO44Dxqq1jvBa@nongnu.org
X-Gm-Message-State: APuU4Z9OuyntZ/+h94OmYrrV3DxrCp4wbSpg9faT63ClGi+IIb9yW8bx
 4bl2gryNQtUaH0p/C9wHYDP0IsytPorvr6dfiHBP25Ew293K4q0cdDOiQrYdOx+cAtRixnSR00c
 ADjNhyU7v3sXd/pZ4HEwVijiSrwGwSEJ/gja49D7B0BXgdymZSBQ7kd6drA==
X-Gm-Gg: AZFdTZdFtTSWCUKZL00XzxpDQk+dxzVVKkdR6zUbARp0AhkF1TecjmwuVdvtAzqIjab
 iz6bkmVz2f/PfT7qxmjv3TTB/iK0Drb/cQmKKmG+YW9+H4PSNWAbuQxwiWk0gC/loFHi6yaeKaE
 gldaspMLcceVeEcVmnZysFqcQslR3NGxRjdC9a8ok5oyi6By39RozorR2+6Gyyu0LBHnOSAkwOx
 4pSGphktKcG1MJFl9wNZKz44dezfuW3gqRFu3eEfM4fJxpC6/KvXTIUGYljuaVjP0w0/PFkSNqz
 w27bsd5CC+hebcpV7i7Wp7TJPaARg8XAYAbpwZZ7E1XD1D1vPH1H1Dcal0Zeqf6oN8S1iubfvmv
 q0mEuOiRv4bmcH7oXHiV1GxRiGffJMF1jp2sNRFoHMe8qr5UgfYyV3cXGSc5sbTb2wTqAB7r1Gr
 7NrAKorKh6agBQz7HJKZ0sbAP3PbwebyNfc9g7sOz44g==
X-Received: by 2002:a05:7301:4d02:b0:36c:a3ae:936e with SMTP id
 5a478bee46e88-38742cf7cfdmr158984eec.5.1796249650136; 
 Wed, 02 Dec 2026 14:14:10 -0800 (PST)
X-Received: by 2002:a05:7301:4d02:b0:36c:a3ae:936e with SMTP id
 5a478bee46e88-38742cf7cfdmr158965eec.5.1796249649566; 
 Wed, 02 Dec 2026 14:14:09 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38567abb870sm102157400eec.25.2026.12.02.14.14.08
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 14:14:09 -0800 (PST)
Message-ID: <8e623a67-d150-42d2-81e8-1ce20f2c1204@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 14:14:08 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-12.0 5/6] tests/functional: boot Linux on qcs6490-cdsp
 under minivm
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org
References: <20261201214715.3042464-1-brian.cain@oss.qualcomm.com>
 <20261201214715.3042464-6-brian.cain@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261201214715.3042464-6-brian.cain@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: RUZ_zI_ShJD7R-PB2t6yHz8ZAd1ttmPj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4OCBTYWx0ZWRfX5ACjujbQHZQG
 zSUPvwrlV9Mrt7LqU+hWgyOAXi3ax+FVfYjB5xEo8aTr+aFnehpdAOcpR2FHesSDiifFqGSuPLL
 fh2hzWfw4LwXzN4+WRy6QjsSORRLSrs=
X-Proofpoint-GUID: RUZ_zI_ShJD7R-PB2t6yHz8ZAd1ttmPj
X-Authority-Analysis: v=2.4 cv=JLuuIMKb c=1 sm=1 tr=0 ts=6b109832 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=tcleQCCPkvz3CZcXkaYA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4OCBTYWx0ZWRfX/GpF1vBV7w7j
 ojFW+cMNB9CUXsIOMW1OWrNf7P4mSBhxVgYc1wJHudIC/Ti3KAZfPH3NBW6LYWhilXi1ZlWdBWw
 vCAzWUBUqUv2NOwvAiYiTrm65i0Jg10DHIPZaRwbykB2zF0T93NLtpqviq2VUhRw0POX1V0oQe+
 kX8RH3nAQblnOGjMNv9f9vHIgc4hqglp3hUnqsoBzHoFcA5zGygvyBojqK5Co1wPAdg/L8IDFIx
 4yYCTv0HnhU48hk1UMI1Na5odoFOHsNknbHb3pLzIC6P5uUqOd3dtHkO1WmlI4Y8sHVZZiIhPJc
 mMUABdyQZ6qXTLQkKV3ZyNKmEPNu59BbLNWoP4y9kqx8XvuB4UMgS8IlM67kWSmQsU0ETKKI2ym
 SWvvoVatRgjPj3L6EJx4d2b12u1+x0bTj1avFWnUAPR3SittT1+xdecrb5PKUtvwyqvquB8+x3h
 mb2TK5cU2KMYSW9Xc4Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020088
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/2026 1:47 PM, Brian Cain wrote:
> Boot the Hexagon Linux kernel and initramfs on qcs6490-cdsp with
> the minivm firmware as -bios.
> 
> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
> ---
>  tests/functional/hexagon/meson.build          |  2 +
>  tests/functional/hexagon/test_minivm_linux.py | 56 +++++++++++++++++++
>  2 files changed, 58 insertions(+)
>  create mode 100755 tests/functional/hexagon/test_minivm_linux.py
> 

Great!
Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

