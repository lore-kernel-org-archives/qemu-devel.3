Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EEF0606A327
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 18:13:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eqv8QgiJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iiPVd/9x
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbMAD-0001A8-HZ; Wed, 09 Dec 2026 13:13:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbMA7-00019j-Ix
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:13:08 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbMA4-0003We-WD
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:13:07 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9Fj8j5218950
 for <qemu-devel@nongnu.org>; Wed, 9 Dec 2026 18:13:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 OaFxZWaI5x/gcmoAQmOevJBYiYR+z06x6QZepLAvQbA=; b=eqv8QgiJd+j4e9pZ
 xIkABZ1WtpuITQ9+iSGtQkRf3GgCUHCLgLTubKssPglW14nAYf4o+me4pipnAm3r
 oxO27FA1ohkb2YKDxno3uq8l43xJOYvX0HC04jsjo4wXjQBf+CEue1rfXmvG3RYa
 1DEQVk73Yp8u+BYdKdsOXnkDti91g52TI0oTXJe72gEmdgbsIh5riNf5loceX2Yl
 5C3LRKyfS7+SttBXCeC0enqb0E5G1ywn/kJb0XPVtojfLJan7oxjHnowIek02Sxr
 gL/xjQb6koHeGBO2z+Ie0VV4ASt2F1Nd/Ubke69hZdueq3KfcYFb9wg7bJ57I1p0
 QcLD5w==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqh1qr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 18:13:02 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-33c35f5ca6cso1758897eec.1
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 10:13:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796839982; x=1797444782; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=OaFxZWaI5x/gcmoAQmOevJBYiYR+z06x6QZepLAvQbA=;
 b=iiPVd/9x9Ghw9n4PMnvzsLbHaJDckK2aisfgfS7rWnNQ6cvBWy1zw+skIyqyRQ3NpX
 3iJlnnyj1kwKojfjc/0s4NgjNzShAAtLibawcLzHoiHyfdhQVETvetiMA4Y0dYdY3C0L
 9WuGEFhQy13mRKTyCflK7Bevqk3jvRokUxw7x9WWU41aQyUo9q9nG6pmZkFnmFrZuGfR
 Fm4teEfcm5cEzJMlrxpmSGHmBUXh6j+unuHhov2bI+F1VlvgaFm/fxz7/+qqvaKywvud
 BgAetrd1yXXZn5YYzur4Vy3mFNlXaf8Y4DYD1P3BIlGCmE5YRL8BmNIjPF9gX3q4J9u5
 8Mrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796839982; x=1797444782;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OaFxZWaI5x/gcmoAQmOevJBYiYR+z06x6QZepLAvQbA=;
 b=x5jzuHaz8a0poef4dN91K5K8vUr7oFFiADAFpBq0VCKWOhRz9Fx1v59MOvsfmxPblK
 7g+PUuixz+pBHcML+V7XLrrlgxcvqHMSeK3bfuiHaYf7uB++5Ns/4UxQDxU6PLtUebS/
 OmQa/tSH6oSxCkBYzHle4dovpPnODeExBS+7ARCKgs2vLQlz9hCBNhm2cJ0Xn4OO/8Sy
 dsRNYQSVxCT/tp3gOaxlHXB6Nl3fABkDgU6LQGFIKJxKAGnitCs6RzO5I/pD+fSs3OOQ
 G2ElzKVGXfNuRC5MEcqDYbjSf92gnnSclaCV7TqKm8N2yUSPfveQJhIT2jX5w1hHaUEt
 p3lA==
X-Forwarded-Encrypted: i=1;
 AL+hErHvCOJJ2voDwZ0H9tdUfqVitYmzVMWM1BpVGagYW+x32jJ3MxrlcC0OYcXuhIa1ORC9itzRHLzAR8HU@nongnu.org
X-Gm-Message-State: AB4q+uED/MzuJdHzClG8icq8kV0jnxjoUtI3zBvFCTmOAvK/gWV3+tCD
 GI5XsqYp6yxk9WKGXORN0YXXF2SEMJACcyGs9zPgfovHjXBr5H3q3q/zWS2FVt8yy2oAR1CAfys
 Wb+xMlSEh9uqxjELByHeGEjer7BT8jq/L1923ZQtGp7p2LYnPuKlx6afwYQ==
X-Gm-Gg: AZFdTZe5gi8XXnl166RblD4DPXQqKl7Ys/iotrAKlseTfVyk7sc3EuOsGt1X52cj27g
 d3wnxbob0UEB1e/dSzCkqK9bQmV5icKK67s2biXCHsP/8lynBCLd7mPZtpfbKaB2aoUA1iypEgL
 ebZYjmjwFJ4xTpUqSpBcjeR7v7WsmPcorEIPs0V9vsfOrRQBnontcoS+Sd2I7E4GrD64cu7JLgw
 LMy8VvJ6JwjCl4I66CaioA3dQtmh6VLe9/bmTqA2T2y++50nwpZPBGg4Nu2+kibRVIwda6MDhnC
 fW5d4bkKXqD+/LvyJTA78yE4qatUKj21UFJh9r8lo75Too9q4fNA1PVZ/ieWtI1McjxxW8unVhx
 hvmtCH78V6ydcVgcRstOJcw8G5cZyNma5ryLGi6Pi4WxBWdJoZ1Or1jMd56f/BmEF/GtYIUrT
X-Received: by 2002:a05:693c:6391:20b0:389:ad60:9c8e with SMTP id
 5a478bee46e88-389bc55f6dbmr2899189eec.9.1796839981937; 
 Wed, 09 Dec 2026 10:13:01 -0800 (PST)
X-Received: by 2002:a05:693c:6391:20b0:389:ad60:9c8e with SMTP id
 5a478bee46e88-389bc55f6dbmr2899164eec.9.1796839981298; 
 Wed, 09 Dec 2026 10:13:01 -0800 (PST)
Received: from localhost ([50.35.35.18]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389becacae2sm22334731eec.3.2026.12.09.10.12.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:13:01 -0800 (PST)
Date: Wed, 9 Dec 2026 10:12:57 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <armbru@redhat.com>, <michael.roth@amd.com>,
 <eblake@redhat.com>, <farosas@suse.de>, <lvivier@redhat.com>,
 <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>, <fustini@kernel.org>,
 <jic23@kernel.org>
Subject: Re: [PATCH v2 24/29] hw/arm/mpam: Implement CMIN/CASSOC storage
Message-ID: <20261209101257.00000765@oss.qualcomm.com>
In-Reply-To: <20261208035813.3983305-25-ruanjinjie@huawei.com>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
 <20261208035813.3983305-25-ruanjinjie@huawei.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b199a2e cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=i0EeH86SAAAA:8 a=EUspDBNiAAAA:8 a=o4w07nd4FGW845W1FegA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: xKkTYPEgr5l8VWarTLESOSBTlYgmaizL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2OCBTYWx0ZWRfX3ZaSP84RPOYy
 l5HESuo+0H9LreSB3OY09WfX1EAm3OoGJ260wtAftZ2D1JjiUNlQqq7MzbVBpuVMDJ8JYyMCGey
 tiOKAKlfkm7/BHmYYCr7M25DGkv6U0s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2OCBTYWx0ZWRfX0BKG8xtJwXil
 BrUqvLRB/Wv1s+owIFojBwul0Ve4H/Pey2SLLZGs+9RBxx7NWHaKJq73SLh3wfB92LgXk4O8mdi
 1iIp+hIYDPGT4xf6JY6yCTCy5zc161RX2QN7GPGPvFgeM+OzV8POqK5pdI4Lv4NcjDWxHZLVfqo
 F7KlCYEqX2U74djSmBCaKeFTQiiHHOdD9U6yjY9SnUQA/6MsaTqClwDi76Wm0FUDV6O1NJ04PHn
 Jja77VoqceFGSKFn6iX+xYBF7VejAyAGe35oxes/n7/X/GqsBVMJSONS9ATYNUaIFnXPxZcOFH5
 zATVRf/ObZBUoGGn9xF9KQiIvQHmL90nNTVnOIqiXKQK4fntQUww2c8GbjEACN8nfwbJKrI/0dV
 6KX2e+fYO2dSAtPqoUXDRD/zNV8dnL/0fQfozmqnYU0+R/cZXkjS7U32jnV8IEJc5cNehvcsDhz
 nEIxQ/HgzFD0u15tR1g==
X-Proofpoint-ORIG-GUID: xKkTYPEgr5l8VWarTLESOSBTlYgmaizL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090068
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=jonathan.cameron@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

On Tue, 8 Dec 2026 11:58:08 +0800
Jinjie Ruan <ruanjinjie@huawei.com> wrote:

> Add MPAMCFG_CMIN and MPAMCFG_CASSOC storage and read/write handling
> per internal PARTID, and advertise HAS_CMIN and HAS_CASSOC (with
> CASSOC_WD) now that the registers exist.  CMIN uses the CMAX width
> (IHI 0099 5.2.4), so both controls encode the same fraction format.
> 
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>


