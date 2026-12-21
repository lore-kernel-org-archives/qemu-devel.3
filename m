Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 428C0607350E
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 19:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AWniZJ9z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BWCyM5G5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xficS-0003zP-Oy; Mon, 21 Dec 2026 14:00:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xficM-0003wj-0x
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 14:00:22 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xficK-0004lI-5f
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 14:00:17 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLFQURX3995162
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 19:00:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 57o48MSZwBn5Q47I39naT9d35R06TIT+zHL/3ur+8Zs=; b=AWniZJ9zlt0pCEBP
 07l8+5j1YnRpL3CUJLHKAa5C7oT80t34Ekh7T1UOXzP1YCrTjIM61UOU73tbTZAO
 yQKK8AYgickae4dq7dKFGGQnaFfaVptWBWt//pFgvIRmkaH2adVIGaVnHn0Gy+FA
 PlEUs+i+hZ4uRdvxkINFVo54hwe2HT7zalSz0yO6TUT5m39mT0TvJ+jtKNY5vxcq
 W3M2WYcMrm2s0JHqtCeTPJA8k2Tk9swVqRA60HhB75qbqaIbgsv6XnG/+rlIWLK8
 dult7Wjqfr+VRvLzyZBHVy8fHaRTWTmUpco8BwiyiviVXSIYjKBU5VvCA9W330Wi
 7JKQTw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wyhp4v-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 19:00:14 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-38ab6e9c69bso65559eec.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 11:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797879613; x=1798484413; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=57o48MSZwBn5Q47I39naT9d35R06TIT+zHL/3ur+8Zs=;
 b=BWCyM5G5DgWnAzBlk2du0jh70Ppd9PQXduXLRFwB12wRfnrN5rGzJ7z46aRhei97OP
 U5p4zwXwAUVoTidLD4cperqK1R2H/n7icFG8HZGQdRTqu9i2yQwEhCtOJY5c+eKrLhls
 znYMTkmZHFa+ggTIBad80pizm+muntqeb3IhUMwMSWf1FZOcxEnmoVrESwGsynEwXJj3
 OfLnMlwL0ttmcZDi3rjJ4W0l9a3BSbn31r24VRWTJijoTcq4qGdUl2egASr/0fRseicf
 JqY04iyZPOYkcZlzt0iUH0yJiZXihE27mIpUsRRc+t5OX6rxjFSH7ssKmosBzl8QxCUv
 G5fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797879613; x=1798484413;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=57o48MSZwBn5Q47I39naT9d35R06TIT+zHL/3ur+8Zs=;
 b=EHBS05yqcqY3rUuCanhSrt/2B+aDjwXPpr4+IopClnXf5PwQ6P3uaM9aGW/6+XHuQT
 TEc6FAKHEBYgbFoyezZd7xO32v+V4bIa/IBc1eMl8VxI6MXUEbiYGLZVRgjj45114Myn
 tYtueGZjr/kqoBwfnVT7Nt7wMNCiO2DvA9tSfydat3EkPpNglf4hPfUAgkWPp2GEhWmP
 Z8RZ17uvA1AO3QDXGuJ8lxVd0i2TJgIQNC9GBBMtZetWVc2ZXNN3f/VoCMi5xL7wj/Kd
 EyiTMKOy6GPn43mK4A28sCwhbAuOirvrU7lHvrRsZPqhdzcweTZa7wA0K4CGjoEOmO5v
 4LOg==
X-Forwarded-Encrypted: i=1;
 AL+hErFlPtqedbKszqAKDUDnY53VTTnMQ9HrorS2SM9HF4hy4Bw1X+z0I5onDHNH0fPOrNCTsjaaoDxnEKj9@nongnu.org
X-Gm-Message-State: AB4q+uEaIkiUwGXhkY0ZeHifNHxXMUVzsiEr1lfLrT7EgVCElDGOx24L
 p6SFSCOGq6KXlomTFpyYQXHj5ukfjCdAoRo4D4QQHAfShEwe4duurqKbaCwxD6fgNFhIsUy7LUh
 P9WHIE6mAXaCzPX7IzvnrrrqAizBO/TjSmLZMgXmA6DvpBrFdXnacngPTuw==
X-Gm-Gg: AZFdTZdahuHgY7qieKG34DEcVujt1poCx21PdJcKdobNeXyyaZsWyR3ZZUl3SkR4+cR
 YGl8NoaMb59W0sVO40KMv6oD2hoX8M9HvEYQqDycrtdGv7NddAoCl+1RaSut1+iPKPf11S2nnp9
 dJWKA6lwZ9Q/Va2xoAZLimEDpcus0wZnFYOroJR7uTBfO5dIykyTynl62s1xjVvH+QOLQDN0JqI
 5mUEZ79qhIHwAQGhs6e0E/6Xw+4Vk0JDeRSYVkyco9Vp4rV3mj/dAy3Uie99ymdybLE9PEi+VlX
 okprDsMI0hSFQt5BSEeJZnmTSauKnlUE9g1EPpsI7jrvBCeepgJoNDthUMIR7XBAX+/q9jcWuBI
 +Tw0Le/MayTcumJHYu7y2xl11thBlWTyGQeUSMuQuzEbaZZuTxZVVt7nDJIn9hQ1mrhUxC+BPcC
 tNspFgGhTnJ4o=
X-Received: by 2002:a05:701a:815b:20b0:187:c940:21b9 with SMTP id
 a92af1059eb24-1c1c3fb70a4mr7146318c88.30.1797879613190; 
 Mon, 21 Dec 2026 11:00:13 -0800 (PST)
X-Received: by 2002:a05:701a:815b:20b0:187:c940:21b9 with SMTP id
 a92af1059eb24-1c1c3fb70a4mr7146281c88.30.1797879612540; 
 Mon, 21 Dec 2026 11:00:12 -0800 (PST)
Received: from localhost ([84.67.163.104]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15eb472absm29230571c88.8.2026.12.21.11.00.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 11:00:12 -0800 (PST)
Date: Mon, 21 Dec 2026 11:00:04 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <armbru@redhat.com>, <michael.roth@amd.com>,
 <eblake@redhat.com>, <farosas@suse.de>, <lvivier@redhat.com>,
 <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>, <fustini@kernel.org>
Subject: Re: [PATCH v3 23/31] tests/data/acpi: Add MPAM expected tables
Message-ID: <20261221110004.00005b56@oss.qualcomm.com>
In-Reply-To: <20261216072917.1129052-24-ruanjinjie@huawei.com>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
 <20261216072917.1129052-24-ruanjinjie@huawei.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MyBTYWx0ZWRfXz2qd7i3NyT3S
 lj2dlGTorD0oFTOVce+j6PiSIVfeWG6LEcjBYfQJnx56rpE5PrC1MbeoGf7xxGcxEiUTCYXmDkb
 8mw/1wJh5YP5fzcWdOrMG2flevrWrEU=
X-Proofpoint-GUID: nl3Lv8HHGMty7vdsXZYUF4DWH1i1uhTg
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b29773e cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=dUrjJ/DJsSuunfmKqw4J+A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=i0EeH86SAAAA:8 a=EUspDBNiAAAA:8 a=-AOe1_N9-h0Cy5IirfIA:9 a=CjuIK1q_8ugA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MyBTYWx0ZWRfX5nWwvMj/7AfX
 CqIl0tzLGjiojeNoCzob5aRu9Olcofkcy0pVy4K1nM0HtyfE2YCSgT+ZbcxhND4ll0w59hXmZs8
 C2rEN3GwPJ5zNtXqnENMFpdDmUrSPWBP6MTsWuq5fXYVH5EZgM0YnfjakyPPg2kLb5O+Cg6bJbg
 xV8BfGcUp8G7d+uieOrDuNo3aTCq5Se96iS1enGhfe3zvGN30kD/4k7klauxJO5IwPDsRoIudW8
 bl3XNl1ftKg8ZiSDO4A9HGx4hGIrhKTBU9QFtkFNGSoc8fFef8zpc5xhKyQQyYq3GgHvwvi81+C
 h2s69NbPmXD/+XjbiYf0QlQ1lFHjyDUxlcfecAu9mTfShjbjyL2W8vizDj0IeivzAtPUtbOPQrI
 QCyA5v6i16cKlT2sP8861pjmYqivRH4MRK1Jbwtc4YoSj45S5RGnpybnYPp+TnoX79XAB9xS7ZK
 TEn3w1neqZd1xPYFRPw==
X-Proofpoint-ORIG-GUID: nl3Lv8HHGMty7vdsXZYUF4DWH1i1uhTg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210043
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=jonathan.cameron@oss.qualcomm.com;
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_2 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 15:29:09 +0800
Jinjie Ruan <ruanjinjie@huawei.com> wrote:

> Add the expected MPAM and PPTT tables for the aarch64 virt machine
> with MPAM enabled.  The MPAM table covers the memory-side MSC and the
> L2/L3 cache MSCs using the default MPAM cache topology.
> 
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
I thought the dance for adding a new table for the first time was
to still add the entrees to the ignore list then add the test the
have this patch.  So kind of the same as a normal update.
That seems to be how Igor did GTDT recently.

So this is fine, but wants to be a after the next patch and there
is a missing precursor patch.

So for this on
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Thanks,

