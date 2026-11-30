Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42635606A329
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:25:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YozGGxw7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TiSl/7PH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY57c-0004FT-Aq; Mon, 30 Nov 2026 12:25:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY57V-0004Dn-J5
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:24:54 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY57S-0002iV-IC
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:24:53 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUGRt1N662118
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 17:24:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 one/0HUu8J4AJ2kGbiZGTevnc7P9NcbkIK8hGb6NcMk=; b=YozGGxw7e74ewY9+
 GC+oHcYbDDb60VWWc2onC8uysWvpUiempeoUGnCJ+j8lO62gkLfwQorv+jFgi5y1
 gq3qVzbbZ6QDmHyFLLNauRRCHAW1O+RTDSYKIoJlUm8sU7oyIj3EhmhOH9AW+c/a
 acBFPdgKmcOp+v9HSlBM5EM1rmnzqYqbffaPUVmGfch/Vp+lHVHDfqj10CpD6DuP
 bY7NhYdD+DVxi61DOfOVzZtaj4QKG3pLk8dolZLBi/F1dT5Jv0zRhDRCBx/crtLy
 MQGg6N8u1qqLh8oVL4uMXcJM+b3y2qrHsz0WIreyjhx/1zG4q/lr6hrRsAvR8DwQ
 vT4guQ==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com
 [209.85.221.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cphr7kg-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 17:24:36 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id
 71dfb90a1353d-5eacc615f73so8269393e0c.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 09:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796059475; x=1796664275; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=one/0HUu8J4AJ2kGbiZGTevnc7P9NcbkIK8hGb6NcMk=;
 b=TiSl/7PHpYoT60l2OSCYcXElcLzBuCmuJnShNPOQvNWEDMowoGHGyQyAIolyHI5nB/
 S6dl4eLBzHR505y1A43buUu4RhFn1dZD3zF8i7QgTvTBbvzfmj+Ptu9YyQ+3UImYPfKU
 Es1cbY3JtCeBtWx8FAiSHj8ctx626DiTjGRnifTdVBVUcv6+deyVM46AunWlWW8bK6L7
 WVWW1hLDhrwA6+KsmA0WdCSPgaprLhRj4hPSZt91LJZMbk6x/wl1bvf7dhdJ1l510upg
 IKWEBip5XjpXAL37e7AYpahhmK6PExh10HFCvn5s8r6YNRTMqwar/VefmqYty255e4CB
 eI1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796059475; x=1796664275;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=one/0HUu8J4AJ2kGbiZGTevnc7P9NcbkIK8hGb6NcMk=;
 b=kKFy1ZefEv+JqQWE5Jn4ACXW9/VhSRpwFJ9Sva6gscYz+sP9oPL/03+D0eEElCvPNY
 eqpEgH3qCD7prdEDmxKITpNjpVuci1aBqpRFoNjpSylp8i3cne7u95qfClH8iIi43PaE
 GOE1MnRhz/qFL9ENodRjVcfu1B1+LvhxFUojQIDIsmm9oi6wKIT3uYFnFdBN/jZhI1EW
 hbzk6eUF7/WsbbT5jn1+XX6NOlLuKywjIbbEgKRZRkMmo95aRkALbc/7onqt6/or5rPJ
 Nm7BdCO0TkiJ27w4BuoeW7n4ZvsiK97A3sZW+FMYFNF72QzErElNV7qyiplYbEhuZDoi
 xuDw==
X-Forwarded-Encrypted: i=1;
 AL+hErEPVklyvVATa0yJl55c20uQ6zXHgPpQVcr20rTAChrvN7wru32gLH2rVBU/dm360VnbcgzsIZMOPa28@nongnu.org
X-Gm-Message-State: APuU4Z9t1uQWF5CuU9H333UOH+VWqAmI1ovOUdjNffT0esmUqJ9i2T+Z
 ASTkxLR3+ov3WKsPvJM0eSfQgYdXs5Rdw3PIvkZAG5rtmTmGy5DO8Vp2uiPlo+ZeVDjeRhLnzNK
 Yejvd4ykx4sZiLnBEXVmWP8/u8OyzCuI4N/+IjU5tXXCssr+DR/Q60xDYEQ==
X-Gm-Gg: AZFdTZc+gWlWnuaYPJfe95fu3QJQ7C/si5GZo6yzPnAE/LFDbTjdUyflyUiLUBrueWz
 U8IF6wYLjJNTfOz+F3OvxM/PuizRVWk68FD08xOdTy9Ore6niqyrGQTdAXc+4A2r11cwkhszFAN
 ECv5iL2dxoZ2T6ufSP0vaRPPQgDyGFwB4qivwoNDpQ8hGUcOUZhmIi1nIRQvEX5W9fiuVdVjbGl
 +Yx2jLpnmK4xhawd8Zcgs73mzbtrlcBBZAe4IlH7VEXb/HgaJa4/cNg9Vg6r538pIi8WAllC5iW
 3KgdZEbLOzCSIVLrmpCRAU3Muy3lXIB6E7k2L1bvpABFVKzE1CDWNmv7Ay1wRKowDoFDQiJ4mT0
 V6oDqR+imBM7I6lgoSLMEBT6FOOyYbt5qNoYYmK+vKzDQ2ChG+6jDJmKKr+O9PfW5LFMSCqlfSp
 FBh2aX04pIkTUsYBv1FRTGYXZBx+t3ZPmh+LvJ
X-Received: by 2002:a05:6122:1d55:b0:5ea:c90d:d1b2 with SMTP id
 71dfb90a1353d-5ee8af14e5dmr22961534e0c.13.1796059475447; 
 Mon, 30 Nov 2026 09:24:35 -0800 (PST)
X-Received: by 2002:a05:6122:1d55:b0:5ea:c90d:d1b2 with SMTP id
 71dfb90a1353d-5ee8af14e5dmr22961477e0c.13.1796059474880; 
 Mon, 30 Nov 2026 09:24:34 -0800 (PST)
Received: from [192.168.1.14] (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8538b2c5sm919861405e9.5.2026.11.30.09.24.33
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 09:24:34 -0800 (PST)
Message-ID: <fa3f85c9-376a-4677-8755-5f846e5ad84a@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 18:24:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] virtio-console: skip NUL terminator in port name
Content-Language: en-US
To: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>, qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Laurent Vivier <lvivier@redhat.com>,
 Amit Shah <amit@kernel.org>, "Michael S. Tsirkin" <mst@redhat.com>
References: <20261130-fix-virtio-console-port-name-v1-1-9a48f86aebc6@linaro.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261130-fix-virtio-console-port-name-v1-1-9a48f86aebc6@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Op/aWC/t c=1 sm=1 tr=0 ts=6b0db154 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=ZduOM7EOSZnAB0ppquMA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: 3WVRZmUDDeZVETQlYPualGdUJTjA7yg_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2OSBTYWx0ZWRfXwJFDuKEblWdw
 ebvI/WL5kZWD745xDRG4/itE0G5VQDK2X/OEa574bSeXtWMrTfj6lll+1wKAfCrstKh6+z+jJ0Z
 RYpsRyObMgtMGPtAZv6y5/ZLaEiVU2k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2OSBTYWx0ZWRfX+BbayGVM9xiP
 hKK5eZJKLj7VfQNLsydWy304LsHy0foDJQ9GGqiVVk+8X463av+fQSY5kxDBuYbTvRCLJ5a1ZOV
 St01+V1ANcZUFBPlX1yWr9qpqLFhlHlKN5SUOB+fHUKI1w2MmpeF3V+Zp/MIgldRvbt35S0Kz5O
 EFU25gCij5dCIZ5fMrRkPL+m0e26ijL5bDHmzP+MiMBVIpE1XX5WaYjlsl2143NrgyWXpsBvHa3
 bxnslyGzPyHNCCo9fE6H3/6cm7U6nx9nk+vtxOXJQXJ/E6JmpHKOyvetvTnL5G/4X41ZX0q4hO7
 Y9xMyDr8Cz0z2PCUg0ReG2DQ+13BN8bSdX7PvJxTT2gA3XMjdikxGod22FNpWgNK/LSlV18TmDU
 XTb7sek6/qFA66xHZBYwjjtUMHLpRmg8zLU+zSYhU1lUW9x/dxglAk2WDMGQKeCQBhq6P9GOiew
 3IgyDmgW2i92BAofFcw==
X-Proofpoint-ORIG-GUID: 3WVRZmUDDeZVETQlYPualGdUJTjA7yg_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300069
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30/11/26 14:07, Manos Pitsidianakis wrote:
> VIRTIO spec says:
> 
>     VIRTIO_CONSOLE_PORT_NAME (7)
> 
>        Sent by the device to give a tag to the port. This control command is immediately followed by the UTF-8 name of the port for identification within the guest (without a NUL terminator).
> 
>    -  Section 5.3.6.2 Multiport Device Operation
> 

I adapted style as:

     hw/virtio/virtio-console: skip NUL terminator in port name

     VIRTIO spec says:

        VIRTIO_CONSOLE_PORT_NAME (7)

           Sent by the device to give a tag to the port. This control
           command is immediately followed by the UTF-8 name of the
           port for identification within the guest (without a NUL
           terminator).

       -  Section 5.3.6.2 Multiport Device Operation

but then I wondered about guest drivers already running and
being migrated, would that confuse them? We could confirm
extending tests/qtest/virtio-serial-test.c coverage.

Fixes: 160600fd137a ("virtio-serial-bus: Add a port 'name' property for 
port discovery in guests")

> Signed-off-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
> ---
>   hw/char/virtio-serial-bus.c | 3 +--
>   1 file changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/hw/char/virtio-serial-bus.c b/hw/char/virtio-serial-bus.c
> index 7fe90571249f1cbdb9a9d095f041d4e048ea506e..cfc48fc1d4ab625b60a59ed840f2f0eb0bd47629 100644
> --- a/hw/char/virtio-serial-bus.c
> +++ b/hw/char/virtio-serial-bus.c
> @@ -473,12 +473,11 @@ static void handle_control_message(VirtIOSerial *vser,

Local var to have one single strlen call?

   size_t name_len = strlen(port->name);

   ...
   buffer_len = sizeof(cpkt) + name_len;

>               virtio_stw_p(vdev, &cpkt.event, VIRTIO_CONSOLE_PORT_NAME);
>               virtio_stw_p(vdev, &cpkt.value, 1);
>   
> -            buffer_len = sizeof(cpkt) + strlen(port->name) + 1;
> +            buffer_len = sizeof(cpkt) + strlen(port->name);
>               buffer = g_malloc(buffer_len);
>   
>               memcpy(buffer, &cpkt, sizeof(cpkt));
>               memcpy(buffer + sizeof(cpkt), port->name, strlen(port->name));
> -            buffer[buffer_len - 1] = 0;

We rather strpadcpy() which makes intent explicit:

   strpadcpy(buffer + sizeof(cpkt), name_len, port->name, '\0');

>   
>               send_control_msg(vser, buffer, buffer_len);
>               g_free(buffer);
> 
> ---
> base-commit: 9cda597a1a3903d090e8e55e23f5b8a859da88ab
> change-id: 20261130-fix-virtio-console-port-name-32be73542009

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>


