Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E419606A329
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 10:46:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=eVhpmks3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GwUT5iKw;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=NdyKvgx/;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=QwNwb3dL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/Eqav/xbhkYQDrOLNvse7ySM5s8mbefvFYylN3QwurE=; b=eVhpmks3MbvTRI2C5QsIoqOjK4
	EMbZ1ZlEnshU0Tylr6uTVh95sSBjnrPtGtTwFyw+Jzi6h6hOnPKZPNKpKPl+t0CQvy33TDEVZcNBP
	/kZXji3UcujA9yMSzNiGEsseptBcFUAdWrZ1645MVa36+cxMtc/wxwl8nS3cQQIW9Sos=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXyu4-0000000022T-1ADm;
	Mon, 30 Nov 2026 10:46:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXyu2-0000000022G-2EHh
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 10:46:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=LVbeKhFoHeJjXUwXEmhdHhhNCj32O93R31hkSVk1IVg=; b=GwUT5iKw93N8r0EPbiNOmEZhDX
 2frhzref1axFFEVtaYhwh7MZhWplANRCvBJny1cRhOG0NqXYImEEl2wtcxwNPI+TPCiMcEA3vjC3i
 0l8FJrk3YSEjpwgWDm/5KDQlQE2C7wbpYQBktN6Kzjiud2tRx/LkcPWN1sEKKIOnSFRg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=LVbeKhFoHeJjXUwXEmhdHhhNCj32O93R31hkSVk1IVg=; b=NdyKvgx/ib8qt+eGLYCLMom+/t
 MBdCunZqeVwglXuD41v9ggp1M0GJPutTNKhxq6AdDfPNcR/1B40dzxy+hKBEB86zX4ZjyZ7GY7BvO
 DzMWDPbSh1aZZmGla17ym10woY+l2sF2mvhIUzhBwt8o5ebVyNjHoW1nYhkgLw/SmEw4=;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXyu0-000000002Yy-4Ah6 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 10:46:34 +0000
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so70980115e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 02:46:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796035586; x=1796640386; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=LVbeKhFoHeJjXUwXEmhdHhhNCj32O93R31hkSVk1IVg=;
 b=QwNwb3dLBW9zMESp+Bx7C/v5y9l0dJh/4+t66bxdTZLepojb5ji23P8la4LdYvq4Bh
 vueDATxwhdZlK4eD/ery9JQg4JJL0c6ljdpb3ofVKgQlLH/wphYf+RjkSDspP71M6lXo
 e+2ynorI9fkXR9JqiK9q9OgJrYIdYHAzQ+cYj1BOFzehTlZvZbEutTV22HKIYPTzqaYA
 qFeNt/7pwrs+4TS4T0wdVbqe+rpORZss76/c0lYyv5E4Do2ha5Hr+TExzPjueKaieTIb
 Ra4Nd8hJZr1ueWsDzedFZxWd9cj8q67zT2atpdFObA/TSAPuf3BNdo4FVgRgzH0ESmMf
 uICQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796035586; x=1796640386;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=LVbeKhFoHeJjXUwXEmhdHhhNCj32O93R31hkSVk1IVg=;
 b=ADBZuPPYpJoSCbKQuYcNhl9hhXf6ZKfYdelPDjakH23SBtnTMrSwQ6YRtkT2DBshG3
 V+Eth9MYaoCQkgpMmQWmTwnhOQm7lv6SejH+VLi1YN0JHXGa3HNz4NLQz1hTC5IiYuoA
 PQ2tO4N8eBIE9sybrzDP3JlGxD/snwfx2Rei3j7a3QRtfWeJLWNjCJjeIMv1hfg+vJBx
 lDpYTkpBcbUKETG8hCyJpuqUFn5Hz8A0MBQ8kdjDzuKjsjXvI5bdwywBrS5peCxJE0wB
 TVba7gvwkHhTgEZvRzP31lFHCgb+sfSFpRlIbW5S4e46Nza7/e98BDCutaghcaqtvPBK
 8iUQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHSTEAgZZ0NGbJ5e6MmyVIEc2PH+gprIAU8+VkvG0EVvvUEMDMxQoBCJOLJJNzdThAdx0CeElsqASvbm8SZ@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/D9JyuK9I81ShK209WhqFtuw4Lpp2Y4cirGRlPnav0Kq8Dmsu6
 A4xIhfpxzDC7TF1RTvrbNzLY79MY5XQewOieIaI7SJ3zpscdu+cqlQTKu61BoMA2GbhOKGHZ79R
 riwl2wHVlqMHYDhqAuu8ovd/hjghyTCpFEz6nSJtS+fNy2KrAv93//HQIFJXaFZlulWaA
X-Gm-Gg: AZFdTZfGjSqxbOct/Zmfezd96Hwxe2BjIpOg6lFMFBorHZf5lvCVFtvRtMDf23LupSv
 G/qttJmaK0zqfRK+eSMgvs83lEpY8TGfpXSkjpmpenmtd92aP2PROPCw29Y7lnjorMDhACjVIp0
 MfUa7COGoM0LNpA+deStdVEi4RgKKfjBSldv/dlHv/1+0s8Oj7rnwp72J4RohGO3vn1zjuHsxfR
 SfpSarrCK5Hq1B43tI77GyoAyABqBKMJGNyD6ZPHlRXCDUZLrRekK3tVvqbRGDrULzDse/u86rq
 0Kxs6CPFk9smX7ep6BJUrAlVSflPhSnRm1jQH7zIVAoWIqNSQ1sa2kAHZ0zg6bKrAVE5dqMjChR
 bCkSk4bruAal3lwekk65TW24TKG2zZqli+NYy6ohQYhx3beF5zVkLtvDSZHJ6vRzOLFUlwK9IB1
 W8r1QPUMomohSFY7Awt7r9hmctk7PVxM0StuHvCqU7Ut9g38S9oPnfcVetSnXe2Ncn6TIA/IwWo
 R9eqVhB4KUyRjVdre4s8Ycc1XuqH0n8rnTYfNrlSId5yoQAaAAi/YRuiwRUuoSdQX5Hio/NijY7
 0Oz70gSk8dERARcdRXMu9p47K8lSsNQiDgo0WJN7iI8Pwt1bU8/zBxSS4xajsjbgBdw8T95bLQQ
 o3D6YzGBccSHmSrQxWgDoYbnQgjQb/zEX+4+bsdeK0Esco4rpK4Co7VJsO1LEatr8Le1Ghhpdl5
 cFiCnUtH9lROlRA34=
X-Received: by 2002:a05:600c:8906:b0:4bb:a60e:a316 with SMTP id
 5b1f17b1804b1-4bba60ea355mr279501605e9.12.1796035586186; 
 Mon, 30 Nov 2026 02:46:26 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb90655f5asm640959685e9.1.2026.11.30.02.46.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 02:46:25 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 10:46:25 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ibd316e5c3e6a0fb600ec4817aa079554464fd942
X-Gerrit-Change-Number: 2208
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2208?usp=email>
X-Gerrit-Commit: d3eadb7af670e3f200bae3ba9c3befc35b643b2e
In-Reply-To: <gerrit.1794904611000.Ibd316e5c3e6a0fb600ec4817aa079554464fd942@gerrit.openvpn.net>
References: <gerrit.1794904611000.Ibd316e5c3e6a0fb600ec4817aa079554464fd942@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0OTA0NjExMDAwLkliZDMxNmU1YzNlNmEwZmI2MDBlYzQ4MTdhYTA3OTU1NDQ2NGZkOTQyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c11ed03960eebbf3e926bcef02a927bd2238ff06-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXyu0-000000002Yy-4Ah6
Subject: [Openvpn-devel] [S] Change in openvpn[master]: clinat: locate the
 TCP/UDP header via the IP header length
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, antonio@mandelbit.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7072617750985152084=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7072617750985152084==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="8k84j2L2l7M="; charset=UTF-8

--8k84j2L2l7M=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2208?usp=3Demail )

Change subject: clinat: locate the TCP/UDP =
header via the IP header length
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E

clinat: locate the TCP/UDP header via the IP header len=
gth

client_nat_transform() adjusted the TCP/UDP checksum at a fixed offset=

of 20 bytes=2E With IP options this rewrote the UDP destination port or
th=
e TCP data offset and flags instead, and for non-first fragments it
modifie=
d payload bytes=2E Use the header length from the IP header and
skip the tr=
ansport checksum for non-first fragments, as mss_fixup_ipv4()
does=2E

Chan=
ge-Id: Ibd316e5c3e6a0fb600ec4817aa079554464fd942
Signed-off-by: Razvan Cojo=
caru <razvanc@mailbox=2Eorg>
Acked-by: Antonio Quartulli <antonio@mandelbit=
=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2208
Message=
-Id: <20261129171625=2E15648-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2E=
mail-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42161=2Ehtml
=
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/cli=
nat=2Ec
1 file changed, 20 insertions(+), 7 deletions(-)




diff --git a/s=
rc/openvpn/clinat=2Ec b/src/openvpn/clinat=2Ec
index fc4acef=2E=2Ea046324 1=
00644
--- a/src/openvpn/clinat=2Ec
+++ b/src/openvpn/clinat=2Ec
@@ -247,32 =
+247,45 @@
 
         ADJUST_CHECKSUM(accumulate, h->ip=2Echeck);
 
+      =
  /* The TCP/UDP header follows any IP options, and only the first
+       =
  * fragment carries it=2E */
+        const int hlen =3D OPENVPN_IPH_GET_L=
EN(h->ip=2Eversion_len);
+        struct buffer l4 =3D *ipbuf;
+        if =
((ntohs(h->ip=2Efrag_off) & OPENVPN_IP_OFFMASK) || hlen < (int)sizeof(struc=
t openvpn_iphdr)
+            || !buf_advance(&l4, hlen))
+        {
+     =
       return;
+        }
+
         if (h->ip=2Eprotocol =3D=3D OPENVPN_IP=
PROTO_TCP)
         {
-            if (BLENZ(ipbuf) >=3D sizeof(struct open=
vpn_iphdr) + sizeof(struct openvpn_tcphdr))
+            if (BLENZ(&l4) >=
=3D sizeof(struct openvpn_tcphdr))
             {
-                ADJUST_C=
HECKSUM(accumulate, h->u=2Etcp=2Echeck);
+                struct openvpn_tc=
phdr *tcp =3D (struct openvpn_tcphdr *)BPTR(&l4);
+                ADJUST_C=
HECKSUM(accumulate, tcp->check);
             }
         }
         else if=
 (h->ip=2Eprotocol =3D=3D OPENVPN_IPPROTO_UDP)
         {
-            if (=
BLENZ(ipbuf) >=3D sizeof(struct openvpn_iphdr) + sizeof(struct openvpn_udph=
dr))
+            if (BLENZ(&l4) >=3D sizeof(struct openvpn_udphdr))
      =
       {
+                struct openvpn_udphdr *udp =3D (struct openvpn_ud=
phdr *)BPTR(&l4);
+
                 /* RFC 768: a UDP checksum of 0 means =
"no checksum computed"=2E
                  * Do not run the incremental ad=
justment over a non-checksum,
                  * or we will write a bogus =
non-zero value into the field=2E
                  */
-                if (=
h->u=2Eudp=2Echeck)
+                if (udp->check)
                 {
-  =
                  ADJUST_CHECKSUM(accumulate, h->u=2Eudp=2Echeck);
+       =
             ADJUST_CHECKSUM(accumulate, udp->check);
 
-                  =
  if (!h->u=2Eudp=2Echeck)
+                    if (!udp->check)
          =
           {
                         /* RFC 768: a computed checksum of 0 =
must be transmitted
                          * as 0xFFFF (one-complement),=
 because 0 is reserved for
                          * "no checksum compute=
d"
                          */
-                        h->u=2Eudp=2Echeck=
 =3D 0xFFFF;
+                        udp->check =3D 0xFFFF;
              =
       }
                 }
             }

-- 
To view, visit https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2208?usp=3Demail
To unsubscribe, or for help=
 writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3D=
email

Gerrit-MessageType: merged
Gerrit-Project: openvpn
Gerrit-Branch: ma=
ster
Gerrit-Change-Id: Ibd316e5c3e6a0fb600ec4817aa079554464fd942
Gerrit-Cha=
nge-Number: 2208
Gerrit-PatchSet: 3
Gerrit-Owner: R=C4=83zvan Cojocaru <raz=
vanc@mailbox=2Eorg>
Gerrit-Reviewer: Antonio Quartulli <antonio@mandelbit=
=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-C=
C: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--8k84j2L2l7M=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2208?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">clinat: locate the TCP/UDP header =
via the IP header length<br><br>client_nat_transform() adjusted the TCP/UDP=
 checksum at a fixed offset<br>of 20 bytes=2E With IP options this rewrote =
the UDP destination port or<br>the TCP data offset and flags instead, and f=
or non-first fragments it<br>modified payload bytes=2E Use the header lengt=
h from the IP header and<br>skip the transport checksum for non-first fragm=
ents, as mss_fixup_ipv4()<br>does=2E<br><br>Change-Id: Ibd316e5c3e6a0fb600e=
c4817aa079554464fd942<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=
=2Eorg&gt;<br>Acked-by: Antonio Quartulli &lt;antonio@mandelbit=2Ecom&gt;<b=
r>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2208<br>Message-Id=
: &lt;20261129171625=2E15648-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://=
www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42161=
=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>-=
--<br>M src/openvpn/clinat=2Ec<br>1 file changed, 20 insertions(+), 7 delet=
ions(-)<br><br></pre>
<pre style=3D"font-family: monospace,monospace; white=
-space: pre-wrap;"><span>diff --git a/src/openvpn/clinat=2Ec b/src/openvpn/=
clinat=2Ec</span><br><span>index fc4acef=2E=2Ea046324 100644</span><br><spa=
n>--- a/src/openvpn/clinat=2Ec</span><br><span>+++ b/src/openvpn/clinat=2Ec=
</span><br><span>@@ -247,32 +247,45 @@</span><br><span> </span><br><span>  =
       ADJUST_CHECKSUM(accumulate, h-&gt;ip=2Echeck);</span><br><span> </sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        /* The TCP/UDP =
header follows any IP options, and only the first</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+         * fragment carries it=2E */</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        const int hlen =3D O=
PENVPN_IPH_GET_LEN(h-&gt;ip=2Eversion_len);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        struct buffer l4 =3D *ipbuf;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        if ((ntohs(h-&gt;ip=2Efrag=
_off) &amp; OPENVPN_IP_OFFMASK) || hlen &lt; (int)sizeof(struct openvpn_iph=
dr)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            || !=
buf_advance(&amp;l4, hlen))</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
          return;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span>         if (h-&gt;ip=2Eprotocol =3D=3D OPENVPN_IPPROTO_TCP)</span><br=
><span>         {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
        if (BLENZ(ipbuf) &gt;=3D sizeof(struct openvpn_iphdr) + sizeof(stru=
ct openvpn_tcphdr))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            if (BLENZ(&amp;l4) &gt;=3D sizeof(struct openvpn_tcphdr))</span=
><br><span>             {</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-                ADJUST_CHECKSUM(accumulate, h-&gt;u=2Etcp=2Echeck);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+                struct =
openvpn_tcphdr *tcp =3D (struct openvpn_tcphdr *)BPTR(&amp;l4);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+                ADJUST_CHECKSUM=
(accumulate, tcp-&gt;check);</span><br><span>             }</span><br><span=
>         }</span><br><span>         else if (h-&gt;ip=2Eprotocol =3D=3D OP=
ENVPN_IPPROTO_UDP)</span><br><span>         {</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-            if (BLENZ(ipbuf) &gt;=3D sizeof(struct =
openvpn_iphdr) + sizeof(struct openvpn_udphdr))</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            if (BLENZ(&amp;l4) &gt;=3D sizeof(s=
truct openvpn_udphdr))</span><br><span>             {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                struct openvpn_udphdr *ud=
p =3D (struct openvpn_udphdr *)BPTR(&amp;l4);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span>                 /* RFC 768: a U=
DP checksum of 0 means &quot;no checksum computed&quot;=2E</span><br><span>=
                  * Do not run the incremental adjustment over a non-checks=
um,</span><br><span>                  * or we will write a bogus non-zero v=
alue into the field=2E</span><br><span>                  */</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-                if (h-&gt;u=2Eudp=2Ec=
heck)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+              =
  if (udp-&gt;check)</span><br><span>                 {</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-                    ADJUST_CHECKSUM(accum=
ulate, h-&gt;u=2Eudp=2Echeck);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+                    ADJUST_CHECKSUM(accumulate, udp-&gt;check);<=
/span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
                if (!h-&gt;u=2Eudp=2Echeck)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+                    if (!udp-&gt;check)</span><br><=
span>                     {</span><br><span>                         /* RFC=
 768: a computed checksum of 0 must be transmitted</span><br><span>        =
                  * as 0xFFFF (one-complement), because 0 is reserved for</=
span><br><span>                          * &quot;no checksum computed&quot;=
</span><br><span>                          */</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-                        h-&gt;u=2Eudp=2Echeck =3D 0=
xFFFF;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             =
           udp-&gt;check =3D 0xFFFF;</span><br><span>                     }=
</span><br><span>                 }</span><br><span>             }</span><b=
r></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2208?usp=3Demail">change 2208</a>=2E To unsubscribe, or for help writi=
ng mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?u=
sp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eo=
rg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://sche=
ma=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2208?usp=3Demail"/><meta itemprop=3D"name" content=3D"V=
iew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType:=
 merged </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
=
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"dis=
play:none"> Gerrit-Change-Id: Ibd316e5c3e6a0fb600ec4817aa079554464fd942 </d=
iv>
<div style=3D"display:none"> Gerrit-Change-Number: 2208 </div>
<div sty=
le=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none">=
 Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: Antonio Quartulli &lt;antonio@m=
andelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arn=
e Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:n=
one"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&=
gt; </div>

</body></html>
--8k84j2L2l7M=--


--===============7072617750985152084==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7072617750985152084==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7072617750985152084==--

